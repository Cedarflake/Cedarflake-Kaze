//! Crash journal for app-owned local receive stages. Recovery never scans
//! receive directories or accepts a deletion path from a peer. The caller
//! supplies the app's private support directory, not cache or destination.
//!
//! Exact-handle deletion is implemented only for local Windows NTFS/ReFS.
//! Unsupported filesystems/platforms preserve stages instead of guessing.
use anyhow::{Context, Result, bail, ensure};
use std::{
    collections::HashMap,
    fs::{self, File, OpenOptions},
    io::{ErrorKind, Read, Write},
    path::{Path, PathBuf},
    sync::{Mutex, OnceLock},
};
use uuid::Uuid;

pub mod clipboard_cache;

const ROOT_NAME: &str = "receive-journal-v1";
const STAGE_PREFIX: &str = ".kaze-receive-";
const MAX_RECORDS: usize = 8192;
const MAX_SCAN: usize = 16384;
const MAX_RECORD: usize = 40960;
const MAGIC: &[u8; 8] = b"KAZERJ01";

#[derive(Debug, Clone)]
pub struct JournalStage {
    pub root: String,
    pub record_id: String,
    pub path: String,
}
#[derive(Debug, Default, Clone)]
pub struct JournalRecovery {
    pub removed: u32,
    pub retained: u32,
    pub invalid: u32,
    pub skipped_live: u32,
    pub scan_limit: bool,
    pub unsupported: bool,
}
#[derive(Debug, Clone, PartialEq, Eq)]
struct Identity {
    volume: u64,
    id: [u8; 16],
    created: i64,
}
#[derive(Debug, Clone)]
struct Record {
    epoch: Uuid,
    id: Uuid,
    parent: String,
    filename: String,
    expected: u64,
    // True ONLY if validated successful writes are sync_all'd before Rust
    // reports success. Without this, short crash remnants are ambiguous.
    durable_write_contract: bool,
    parent_id: Identity,
    directory_id: Identity,
    file_id: Identity,
}
struct Epoch {
    id: Uuid,
    dir: PathBuf,
    key: [u8; 32],
    records: usize,
    // Held for OS process lifetime, including retiring Flutter engines.
    _lease: File,
}
fn epochs() -> &'static Mutex<HashMap<PathBuf, Epoch>> {
    static EPOCHS: OnceLock<Mutex<HashMap<PathBuf, Epoch>>> = OnceLock::new();
    EPOCHS.get_or_init(|| Mutex::new(HashMap::new()))
}
fn stage_name(id: Uuid) -> String {
    format!("{STAGE_PREFIX}{}", id.simple())
}
fn epoch_name(id: Uuid) -> String {
    format!("epoch-{}", id.simple())
}
fn parse_id(name: &str, prefix: &str, suffix: &str) -> Option<Uuid> {
    let s = name.strip_prefix(prefix)?.strip_suffix(suffix)?;
    let id = Uuid::parse_str(s).ok()?;
    (id.simple().to_string() == s && id.get_version_num() == 4).then_some(id)
}
// RFC 2104 HMAC-SHA256, with the existing application's SHA-256 primitive.
fn auth(key: &[u8; 32], data: &[u8]) -> [u8; 32] {
    let key = ring::hmac::Key::new(ring::hmac::HMAC_SHA256, key);
    ring::hmac::sign(&key, data)
        .as_ref()
        .try_into()
        .expect("HMAC-SHA256 tag")
}
fn seal(key: &[u8; 32], mut bytes: Vec<u8>) -> Vec<u8> {
    bytes.extend_from_slice(&auth(key, &bytes));
    bytes
}
fn unseal<'a>(key: &[u8; 32], bytes: &'a [u8]) -> Result<&'a [u8]> {
    let end = bytes
        .len()
        .checked_sub(32)
        .context("Short journal record")?;
    let key = ring::hmac::Key::new(ring::hmac::HMAC_SHA256, key);
    ring::hmac::verify(&key, &bytes[..end], &bytes[end..])
        .map_err(|_| anyhow::anyhow!("Unauthenticated journal record"))?;
    Ok(&bytes[..end])
}
fn safe_filename(s: &str) -> bool {
    if s.is_empty()
        || s.len() > 1024
        || matches!(s, "." | "..")
        || s.ends_with(['.', ' '])
        || s.starts_with(' ')
        || s.to_ascii_lowercase().starts_with(STAGE_PREFIX)
        || s.chars().any(|c| {
            c.is_control() || matches!(c, '/' | '\\' | ':' | '<' | '>' | '"' | '|' | '?' | '*')
        })
    {
        return false;
    }
    let stem = s
        .split('.')
        .next()
        .unwrap_or_default()
        .trim_end()
        .to_ascii_uppercase();
    if matches!(
        stem.as_str(),
        "CON" | "PRN" | "AUX" | "NUL" | "CONIN$" | "CONOUT$"
    ) {
        return false;
    }
    !["COM", "LPT"].iter().any(|p| {
        stem.strip_prefix(p).is_some_and(|d| {
            matches!(
                d,
                "1" | "2" | "3" | "4" | "5" | "6" | "7" | "8" | "9" | "¹" | "²" | "³"
            )
        })
    })
}
fn put_str(b: &mut Vec<u8>, s: &str) -> Result<()> {
    let n: u32 = s.len().try_into()?;
    b.extend_from_slice(&n.to_le_bytes());
    b.extend_from_slice(s.as_bytes());
    Ok(())
}
fn put_id(b: &mut Vec<u8>, i: &Identity) {
    b.extend_from_slice(&i.volume.to_le_bytes());
    b.extend_from_slice(&i.id);
    b.extend_from_slice(&i.created.to_le_bytes());
}
fn encode(key: &[u8; 32], r: &Record) -> Result<Vec<u8>> {
    ensure!(safe_filename(&r.filename), "Unsafe filename");
    let mut b = MAGIC.to_vec();
    b.extend_from_slice(r.epoch.as_bytes());
    b.extend_from_slice(r.id.as_bytes());
    b.extend_from_slice(&r.expected.to_le_bytes());
    b.push(u8::from(r.durable_write_contract));
    put_id(&mut b, &r.parent_id);
    put_id(&mut b, &r.directory_id);
    put_id(&mut b, &r.file_id);
    put_str(&mut b, &r.parent)?;
    put_str(&mut b, &r.filename)?;
    ensure!(b.len() + 32 <= MAX_RECORD, "Oversized journal record");
    Ok(seal(key, b))
}
struct Reader<'a>(&'a [u8]);
impl<'a> Reader<'a> {
    fn take(&mut self, n: usize) -> Result<&'a [u8]> {
        ensure!(n <= self.0.len(), "Truncated record");
        let (s, t) = self.0.split_at(n);
        self.0 = t;
        Ok(s)
    }
    fn array<const N: usize>(&mut self) -> Result<[u8; N]> {
        Ok(self.take(N)?.try_into()?)
    }
    fn string(&mut self, max: usize) -> Result<String> {
        let n = u32::from_le_bytes(self.array()?) as usize;
        ensure!(n <= max, "Oversized string");
        Ok(std::str::from_utf8(self.take(n)?)?.to_owned())
    }
    fn identity(&mut self) -> Result<Identity> {
        Ok(Identity {
            volume: u64::from_le_bytes(self.array()?),
            id: self.array()?,
            created: i64::from_le_bytes(self.array()?),
        })
    }
}
fn decode(key: &[u8; 32], bytes: &[u8], epoch: Uuid, id: Uuid) -> Result<Record> {
    ensure!(bytes.len() <= MAX_RECORD, "Oversized record");
    let mut r = Reader(unseal(key, bytes)?);
    ensure!(r.take(8)? == MAGIC, "Unknown journal version");
    ensure!(
        Uuid::from_bytes(r.array()?) == epoch && Uuid::from_bytes(r.array()?) == id,
        "Wrong entry ID"
    );
    let expected = u64::from_le_bytes(r.array()?);
    let durable_write_contract = match r.take(1)?[0] {
        0 => false,
        1 => true,
        _ => bail!("Unknown writer contract"),
    };
    let parent_id = r.identity()?;
    let directory_id = r.identity()?;
    let file_id = r.identity()?;
    let parent = r.string(32768)?;
    let filename = r.string(1024)?;
    ensure!(
        r.0.is_empty() && Path::new(&parent).is_absolute() && safe_filename(&filename),
        "Invalid record path"
    );
    Ok(Record {
        epoch,
        id,
        parent,
        filename,
        expected,
        durable_write_contract,
        parent_id,
        directory_id,
        file_id,
    })
}
#[derive(Clone, Copy, PartialEq, Eq)]
enum Marker {
    Verified,
    Failed,
}
impl Marker {
    fn suffix(self) -> &'static str {
        match self {
            Self::Verified => ".verified",
            Self::Failed => ".failed",
        }
    }
    fn payload(self, epoch: Uuid, id: Uuid) -> Vec<u8> {
        let mut b = b"KAZERJ01/marker/".to_vec();
        b.extend_from_slice(self.suffix().as_bytes());
        b.extend_from_slice(epoch.as_bytes());
        b.extend_from_slice(id.as_bytes());
        b
    }
    fn path(self, dir: &Path, id: Uuid) -> PathBuf {
        dir.join(format!("{}{}", id.simple(), self.suffix()))
    }
}
fn epoch_payload(epoch: Uuid) -> Vec<u8> {
    let mut b = b"KAZERJ01/epoch/".to_vec();
    b.extend_from_slice(epoch.as_bytes());
    b
}
fn record_path(dir: &Path, id: Uuid) -> PathBuf {
    dir.join(format!("{}.record", id.simple()))
}
fn missing(e: &anyhow::Error) -> bool {
    e.downcast_ref::<std::io::Error>()
        .is_some_and(|e| e.kind() == ErrorKind::NotFound)
}
// A torn record is never reconstructed or trusted.
fn create_record(path: &Path, bytes: &[u8]) -> Result<()> {
    let mut f = OpenOptions::new().write(true).create_new(true).open(path)?;
    f.write_all(bytes)?;
    f.sync_all()?;
    Ok(())
}
fn read_record(path: &Path, max: usize) -> Result<Option<Vec<u8>>> {
    match platform::open_metadata(path) {
        Ok(f) => {
            let mut b = Vec::new();
            f.take((max + 1) as u64).read_to_end(&mut b)?;
            ensure!(b.len() <= max, "Oversized metadata");
            Ok(Some(b))
        }
        Err(e) if missing(&e) => Ok(None),
        Err(e) => Err(e),
    }
}
fn required(path: &Path, max: usize) -> Result<Vec<u8>> {
    read_record(path, max)?.context("Missing journal metadata")
}
fn marker(key: &[u8; 32], dir: &Path, epoch: Uuid, id: Uuid, m: Marker) -> Result<bool> {
    let Some(b) = read_record(&m.path(dir, id), 128)? else {
        return Ok(false);
    };
    ensure!(unseal(key, &b)? == m.payload(epoch, id), "Invalid marker");
    Ok(true)
}

fn read_key(root: &Path) -> Result<[u8; 32]> {
    let path = root.join("key-v1");
    if let Some(b) = read_record(&path, 32)? {
        return b.try_into().map_err(|_| anyhow::anyhow!("Invalid key"));
    }
    let mut key = [0u8; 32];
    use ring::rand::SecureRandom;
    ring::rand::SystemRandom::new()
        .fill(&mut key)
        .map_err(|_| anyhow::anyhow!("Could not initialize the journal key"))?;
    match create_record(&path, &key) {
        Ok(()) => Ok(key),
        Err(e)
            if e.downcast_ref::<std::io::Error>()
                .is_some_and(|e| e.kind() == ErrorKind::AlreadyExists) =>
        {
            required(&path, 32)?
                .try_into()
                .map_err(|_| anyhow::anyhow!("Incomplete key"))
        }
        Err(e) => Err(e),
    }
}
fn journal_root(root: &str) -> Result<PathBuf> {
    ensure!(
        platform::SUPPORTED,
        "No exact-handle crash deletion on this platform"
    );
    let path = Path::new(root);
    ensure!(
        path.file_name().and_then(|s| s.to_str()) == Some(ROOT_NAME),
        "Expected app-owned journal directory"
    );
    let parent = platform::physical_directory(path.parent().context("Missing root parent")?)?;
    let target = parent.join(ROOT_NAME);
    match fs::create_dir(&target) {
        Ok(()) => (),
        Err(e) if e.kind() == ErrorKind::AlreadyExists => (),
        Err(e) => return Err(e.into()),
    }
    platform::physical_directory(&target)
}
fn new_epoch(root: &Path) -> Result<Epoch> {
    let key = read_key(root)?;
    let id = Uuid::new_v4();
    let dir = root.join(epoch_name(id));
    fs::create_dir(&dir)?;
    let dir = platform::physical_directory(&dir)?;
    let lease = platform::create_lease(&dir.join("lease"))?;
    lease
        .try_lock()
        .map_err(|e| anyhow::anyhow!("Could not lock process journal lease: {e}"))?;
    // A manifest appears only AFTER the real OS lock has been acquired.
    platform::write_manifest(&dir, &lease, id, &key)?;
    Ok(Epoch {
        id,
        dir,
        key,
        records: 0,
        _lease: lease,
    })
}
fn with_epoch<T>(root: &Path, f: impl FnOnce(&mut Epoch) -> Result<T>) -> Result<T> {
    let mut all = epochs()
        .lock()
        .map_err(|_| anyhow::anyhow!("Journal registry poisoned"))?;
    if !all.contains_key(root) {
        let e = new_epoch(root)?;
        all.insert(root.to_owned(), e);
    }
    f(all.get_mut(root).context("Missing current epoch")?)
}
/// Only opt out on a known unsupported volume. A failed identity check or
/// a damaged journal on a supported drive can never authorize a path fallback.
pub fn journal_reserve(
    root: String,
    destination_parent: String,
    filename: String,
    expected_size: u64,
) -> Result<Option<JournalStage>> {
    if !platform::supports_target(Path::new(&destination_parent))? {
        return Ok(None);
    }
    journal_create_local_stage(root, destination_parent, filename, expected_size, true).map(Some)
}

/// Native creation proves ownership, rather than registering a caller's
/// preexisting path. The caller supplies the same physical destination parent
/// and sanitized base name it would otherwise use to create a local stage.
/// Failure never authorizes deleting an existing stage or destination.
fn journal_create_local_stage(
    root: String,
    destination_parent: String,
    filename: String,
    expected_size: u64,
    durable_write_contract: bool,
) -> Result<JournalStage> {
    ensure!(safe_filename(&filename), "Unsafe stage filename");
    let root = journal_root(&root)?;
    let parent = platform::physical_directory(Path::new(&destination_parent))?;
    ensure!(!parent.starts_with(&root), "Cannot receive into journal");
    ensure!(
        !parent.components().any(|c| c
            .as_os_str()
            .to_string_lossy()
            .to_ascii_lowercase()
            .starts_with(STAGE_PREFIX)),
        "Cannot receive into staging directory"
    );
    with_epoch(&root, |e| {
        ensure!(
            e.records < MAX_RECORDS,
            "Process journal record limit reached"
        );
        let id = Uuid::new_v4();
        let (parent_id, directory_id, file_id, path) =
            platform::create_stage(&parent, id, &filename)?;
        let r = Record {
            epoch: e.id,
            id,
            parent: parent.to_str().context("Non-Unicode parent")?.to_owned(),
            filename,
            expected: expected_size,
            durable_write_contract,
            parent_id,
            directory_id,
            file_id,
        };
        // An index write failure leaves an unindexed stage, which is never
        // guessed at during recovery.
        create_record(&record_path(&e.dir, id), &encode(&e.key, &r)?)?;
        e.records += 1;
        Ok(JournalStage {
            root: root
                .to_str()
                .context("Non-Unicode journal root")?
                .to_owned(),
            record_id: id.simple().to_string(),
            path: {
                let s = path.to_str().context("Non-Unicode path")?;
                // Win32 handle queries return verbatim DOS paths. Keep that
                // canonical form in the signed record, but return the normal
                // local path expected by Dart's existing path helpers.
                s.strip_prefix(r"\\?\").unwrap_or(s).to_owned()
            },
        })
    })
}
fn current_record(e: &Epoch, id: Uuid) -> Result<Record> {
    decode(
        &e.key,
        &required(&record_path(&e.dir, id), MAX_RECORD)?,
        e.id,
        id,
    )
}
fn mark(root: &str, id: &str, m: Marker) -> Result<()> {
    let id = parse_id(id, "", "").context("Invalid record ID")?;
    let root = journal_root(root)?;
    with_epoch(&root, |e| {
        current_record(e, id)?;
        let opposite = if m == Marker::Verified {
            Marker::Failed
        } else {
            Marker::Verified
        };
        ensure!(
            !marker(&e.key, &e.dir, e.id, id, opposite)?,
            "Conflicting terminal marker"
        );
        if !marker(&e.key, &e.dir, e.id, id, m)? {
            create_record(&m.path(&e.dir, id), &seal(&e.key, m.payload(e.id, id)))?;
        }
        Ok(())
    })
}
/// Call after Rust validated success and released the writer, before publish.
/// If this fails, keep the verified stage, and never mark it failed.
fn journal_mark_verified(root: String, record_id: String) -> Result<()> {
    mark(&root, &record_id, Marker::Verified)
}
/// Terminal failure only after Rust released writer. Not a checksum retry.
#[cfg(test)]
fn journal_mark_failed(root: String, record_id: String) -> Result<()> {
    mark(&root, &record_id, Marker::Failed)
}
/// Optional live cleanup for a journal-owned failed stage. The same exact
/// handle proof is used as for crash recovery. The caller must already have
/// released the writer, and must not fall back to arbitrary path deletion
/// after an inconclusive native result.
pub fn journal_discard_failed(root: String, record_id: String) -> Result<bool> {
    mark(&root, &record_id, Marker::Failed)?;
    let root = journal_root(&root)?;
    let id = parse_id(&record_id, "", "").context("Invalid record ID")?;
    with_epoch(&root, |e| {
        let r = current_record(e, id)?;
        ensure!(
            marker(&e.key, &e.dir, e.id, id, Marker::Failed)?
                && !marker(&e.key, &e.dir, e.id, id, Marker::Verified)?,
            "Not a proven terminal failed stage"
        );
        match platform::recover_stage(&r, true)? {
            Action::Removed | Action::Absent => {
                retire_metadata(&e.dir, id)?;
                e.records = e.records.saturating_sub(1);
                Ok(true)
            }
            Action::Retain => Ok(false),
        }
    })
}
/// Only the native writer may reopen a stage. Inspect the handle before
/// any truncation and deny reuse after verification or terminal failure.
pub(super) fn open_writer(stage: &JournalStage, size: u64) -> Result<File> {
    let root = journal_root(&stage.root)?;
    let id = parse_id(&stage.record_id, "", "").context("Invalid record ID")?;
    with_epoch(&root, |e| {
        let r = current_record(e, id)?;
        ensure!(r.expected == size, "Upload size changed");
        for marker_type in [Marker::Verified, Marker::Failed] {
            ensure!(
                !marker(&e.key, &e.dir, e.id, id, marker_type)?,
                "Stage already closed"
            );
        }
        platform::open_writer(&r)
    })
}

/// Publish only the exact verified stage. The journal names the final parent
/// and basename. No replacement path or overwrite option crosses the bridge.
pub fn journal_publish(stage: JournalStage) -> Result<String> {
    journal_mark_verified(stage.root.clone(), stage.record_id.clone())?;
    let root = journal_root(&stage.root)?;
    let id = parse_id(&stage.record_id, "", "").context("Invalid record ID")?;
    let published = with_epoch(&root, |e| {
        let record = current_record(e, id)?;
        platform::publish(&record)
    })?;
    // The move has committed. Housekeeping must not change the file result.
    if journal_finish(stage.root, stage.record_id).is_err() {
        tracing::warn!("Receive journal cleanup deferred");
    }
    Ok(published)
}

fn retire_metadata(dir: &Path, id: Uuid) -> Result<()> {
    // Index first; never remove a verified marker while its index survives.
    platform::remove_metadata(&record_path(dir, id))?;
    for m in [Marker::Verified, Marker::Failed] {
        if let Err(e) = platform::remove_metadata(&m.path(dir, id)) {
            if !missing(&e) {
                return Err(e);
            }
        }
    }
    Ok(())
}
/// Caller has published or discarded the stage. This only retires metadata;
/// if the exact generated directory survives, retain all markers and index.
fn journal_finish(root: String, record_id: String) -> Result<()> {
    let root = journal_root(&root)?;
    let id = parse_id(&record_id, "", "").context("Invalid record ID")?;
    with_epoch(&root, |e| {
        let r = current_record(e, id)?;
        marker(&e.key, &e.dir, e.id, id, Marker::Verified)?;
        marker(&e.key, &e.dir, e.id, id, Marker::Failed)?;
        ensure!(
            platform::stage_absent(&r)?,
            "Stage still exists or is ambiguous"
        );
        retire_metadata(&e.dir, id)?;
        e.records = e.records.saturating_sub(1);
        Ok(())
    })
}
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Action {
    Removed,
    Absent,
    Retain,
}
fn eligible(r: &Record, failed: bool, size: u64) -> bool {
    failed || (r.durable_write_contract && size < r.expected)
}
fn recover_record(
    root: &Path,
    dir: &Path,
    key: &[u8; 32],
    epoch: Uuid,
    id: Uuid,
    out: &mut JournalRecovery,
) -> Result<()> {
    let r = decode(
        key,
        &required(&record_path(dir, id), MAX_RECORD)?,
        epoch,
        id,
    )?;
    ensure!(
        !Path::new(&r.parent).starts_with(root),
        "Record addresses journal"
    );
    let verified = marker(key, dir, epoch, id, Marker::Verified)?;
    let failed = marker(key, dir, epoch, id, Marker::Failed)?;
    ensure!(!(verified && failed), "Conflicting markers");
    if verified {
        if platform::stage_absent(&r)? {
            retire_metadata(dir, id)?;
        } else {
            out.retained += 1;
        }
        return Ok(());
    }
    match platform::recover_stage(&r, failed)? {
        Action::Removed => {
            out.removed += 1;
            retire_metadata(dir, id)?;
        }
        Action::Absent => retire_metadata(dir, id)?,
        Action::Retain => out.retained += 1,
    }
    Ok(())
}
/// Inspect authenticated entries only inside dead OS process epochs. A
/// same-process isolate or engine restart must not recover its old writes.
/// Run from a native background worker, before accepting any new transfers.
pub fn journal_recover(root: String) -> Result<JournalRecovery> {
    recover_epochs(root, MAX_SCAN)
}

fn recover_epochs(root: String, mut budget: usize) -> Result<JournalRecovery> {
    let mut out = JournalRecovery::default();
    if !platform::SUPPORTED {
        out.unsupported = true;
        return Ok(out);
    }
    let root = journal_root(&root)?;
    let key = read_key(&root)?;
    for entry in fs::read_dir(&root)? {
        if budget == 0 {
            out.scan_limit = true;
            break;
        }
        budget -= 1;
        let Ok(entry) = entry else {
            out.invalid += 1;
            continue;
        };
        let Some(epoch) = entry
            .file_name()
            .to_str()
            .and_then(|s| parse_id(s, "epoch-", ""))
        else {
            continue;
        };
        let dir = entry.path();
        let attempt: Result<()> = (|| {
            platform::physical_directory(&dir)?;
            if epochs()
                .lock()
                .map_err(|_| anyhow::anyhow!("Registry poisoned"))?
                .get(&root)
                .is_some_and(|e| e.id == epoch)
            {
                out.skipped_live += 1;
                return Ok(());
            }
            let sealed = required(&dir.join("epoch"), 192)?;
            let payload = unseal(&key, &sealed)?;
            // Old manifests authenticate the UUID but do not authorize
            // removal of the directory or its lease.
            let legacy = payload == epoch_payload(epoch);
            let lease = platform::open_old_lease(&dir.join("lease"))?;
            if lease.try_lock().is_err() {
                out.skipped_live += 1;
                return Ok(());
            }
            if !legacy {
                platform::verify_manifest(&dir, &lease, epoch, payload)?;
            }
            let mut count = 0;
            let mut complete = true;
            for entry in fs::read_dir(&dir)? {
                if budget == 0 || count >= MAX_RECORDS {
                    out.scan_limit = true;
                    complete = false;
                    break;
                }
                budget -= 1;
                let Ok(entry) = entry else {
                    complete = false;
                    out.invalid += 1;
                    continue;
                };
                let Some(id) = entry
                    .file_name()
                    .to_str()
                    .and_then(|s| parse_id(s, "", ".record"))
                else {
                    continue;
                };
                count += 1;
                if recover_record(&root, &dir, &key, epoch, id, &mut out).is_err() {
                    complete = false;
                    out.invalid += 1;
                }
            }
            if !legacy && complete {
                platform::retire_empty_epoch(&dir, lease, epoch, &sealed, &key)?;
            }
            Ok(())
        })();
        if attempt.is_err() {
            out.invalid += 1
        }
    }
    Ok(out)
}
#[cfg(not(windows))]
mod platform {
    use super::*;
    pub(super) const SUPPORTED: bool = false;
    pub(super) fn supports_target(_: &Path) -> Result<bool> {
        Ok(false)
    }
    pub(super) fn open_writer(_: &Record) -> Result<File> {
        bail!("Unsupported")
    }
    pub(super) fn publish(_: &Record) -> Result<String> {
        bail!("Unsupported")
    }
    pub(super) fn physical_directory(_: &Path) -> Result<PathBuf> {
        bail!("Unsupported")
    }
    pub(super) fn open_metadata(path: &Path) -> Result<File> {
        use std::os::unix::fs::MetadataExt;
        let meta = fs::symlink_metadata(path)?;
        ensure!(
            meta.is_file() && meta.nlink() == 1 && fs::canonicalize(path)? == path,
            "Invalid metadata"
        );
        let file = File::open(path)?;
        let opened = file.metadata()?;
        ensure!(
            opened.dev() == meta.dev() && opened.ino() == meta.ino(),
            "Metadata replaced"
        );
        Ok(file)
    }
    pub(super) fn create_lease(_: &Path) -> Result<File> {
        bail!("Unsupported")
    }
    pub(super) fn open_old_lease(_: &Path) -> Result<File> {
        bail!("Unsupported")
    }
    pub(super) fn write_manifest(_: &Path, _: &File, _: Uuid, _: &[u8; 32]) -> Result<()> {
        bail!("Unsupported")
    }
    pub(super) fn verify_manifest(_: &Path, _: &File, _: Uuid, _: &[u8]) -> Result<()> {
        bail!("Unsupported")
    }
    pub(super) fn retire_empty_epoch(
        _: &Path,
        _: File,
        _: Uuid,
        _: &[u8],
        _: &[u8; 32],
    ) -> Result<()> {
        bail!("Unsupported")
    }
    pub(super) fn create_stage(
        _: &Path,
        _: Uuid,
        _: &str,
    ) -> Result<(Identity, Identity, Identity, PathBuf)> {
        bail!("Unsupported")
    }
    pub(super) fn remove_metadata(_: &Path) -> Result<()> {
        bail!("Unsupported")
    }
    pub(super) fn stage_absent(_: &Record) -> Result<bool> {
        bail!("Unsupported")
    }
    pub(super) fn recover_stage(_: &Record, _: bool) -> Result<Action> {
        bail!("Unsupported")
    }
}

#[cfg(windows)]
mod platform {
    use super::*;
    use std::{
        ffi::{OsString, c_void},
        os::windows::{
            ffi::{OsStrExt, OsStringExt},
            fs::{MetadataExt, OpenOptionsExt},
            io::{AsRawHandle, RawHandle},
        },
        path::Prefix,
    };
    pub(super) const SUPPORTED: bool = true;
    const READ_ATTRS: u32 = 0x80;
    const DELETE: u32 = 0x10000;
    const READ: u32 = 0x80000000;
    const WRITE: u32 = 0x40000000;
    const SHARE_READ: u32 = 1;
    const SHARE_WRITE: u32 = 2;
    const SHARE_DELETE: u32 = 4;
    const OPEN_REPARSE: u32 = 0x00200000;
    const BACKUP: u32 = 0x02000000;
    const ATTR_REPARSE: u32 = 0x400;
    const ATTR_DIR: u32 = 0x10;
    const BASIC_INFO: i32 = 0;
    const STANDARD_INFO: i32 = 1;
    const DISPOSITION_INFO: i32 = 4;
    const ATTR_TAG_INFO: i32 = 9;
    const ID_INFO: i32 = 18;
    #[repr(C)]
    struct WinId {
        volume: u64,
        id: [u8; 16],
    }
    #[repr(C)]
    struct Basic {
        created: i64,
        accessed: i64,
        written: i64,
        changed: i64,
        attrs: u32,
    }
    #[repr(C)]
    struct Standard {
        allocation: i64,
        length: i64,
        links: u32,
        delete_pending: u8,
        directory: u8,
    }
    #[repr(C)]
    struct AttributeTag {
        attrs: u32,
        _tag: u32,
    }
    #[repr(C)]
    struct Disposition {
        delete_file: u8,
    }

    #[link(name = "kernel32")]
    unsafe extern "system" {
        fn GetFileInformationByHandleEx(
            h: RawHandle,
            class: i32,
            info: *mut c_void,
            size: u32,
        ) -> i32;
        fn SetFileInformationByHandle(
            h: RawHandle,
            class: i32,
            info: *const c_void,
            size: u32,
        ) -> i32;
        fn GetFinalPathNameByHandleW(h: RawHandle, path: *mut u16, size: u32, flags: u32) -> u32;
        fn GetVolumeInformationByHandleW(
            h: RawHandle,
            volume_name: *mut u16,
            volume_size: u32,
            serial: *mut u32,
            max_component: *mut u32,
            flags: *mut u32,
            fs_name: *mut u16,
            fs_size: u32,
        ) -> i32;
    }
    fn info<T>(file: &File, class: i32) -> Result<T> {
        let mut v = std::mem::MaybeUninit::<T>::zeroed();
        // SAFETY: each class uses its exact repr(C) output struct. Buffer
        // capacity is the advertised size and File owns a valid live handle.
        let ok = unsafe {
            GetFileInformationByHandleEx(
                file.as_raw_handle(),
                class,
                v.as_mut_ptr().cast(),
                std::mem::size_of::<T>() as u32,
            )
        };
        if ok == 0 {
            return Err(std::io::Error::last_os_error().into());
        }
        Ok(unsafe { v.assume_init() })
    }
    fn identity(file: &File, dir: bool) -> Result<(Identity, u64)> {
        let attrs: AttributeTag = info(file, ATTR_TAG_INFO)?;
        let std: Standard = info(file, STANDARD_INFO)?;
        ensure!(attrs.attrs & ATTR_REPARSE == 0, "Reparse target");
        ensure!(
            (attrs.attrs & ATTR_DIR != 0) == dir && (std.directory != 0) == dir,
            "Wrong object type"
        );
        ensure!(
            std.delete_pending == 0 && std.length >= 0,
            "Ambiguous file state"
        );
        if !dir {
            ensure!(std.links == 1, "Multiple file links");
        }
        let id: WinId = info(file, ID_INFO)?;
        let basic: Basic = info(file, BASIC_INFO)?;
        ensure!(
            id.volume != 0 && id.id != [0; 16] && basic.created != 0,
            "Unknown identity"
        );
        Ok((
            Identity {
                volume: id.volume,
                id: id.id,
                created: basic.created,
            },
            std.length as u64,
        ))
    }
    fn final_path(f: &File) -> Result<PathBuf> {
        let mut buf = vec![0u16; 32768];
        // SAFETY: buffer is valid for precisely the given count of UTF-16
        // units, and File remains open throughout the API call.
        let len = unsafe {
            GetFinalPathNameByHandleW(f.as_raw_handle(), buf.as_mut_ptr(), buf.len() as u32, 0)
        };
        if len == 0 {
            return Err(std::io::Error::last_os_error().into());
        }
        ensure!((len as usize) < buf.len(), "Final path too long");
        Ok(PathBuf::from(OsString::from_wide(&buf[..len as usize])))
    }
    fn local_drive(path: &Path) -> bool {
        path.is_absolute()
            && matches!(path.components().next(),Some(std::path::Component::Prefix(p)) if matches!(p.kind(),Prefix::Disk(_)|Prefix::VerbatimDisk(_)))
    }
    fn supported_fs(f: &File) -> Result<bool> {
        let mut buf = [0u16; 64];
        // SAFETY: optional outputs null; filesystem output has 64 UTF-16 units.
        let ok = unsafe {
            GetVolumeInformationByHandleW(
                f.as_raw_handle(),
                std::ptr::null_mut(),
                0,
                std::ptr::null_mut(),
                std::ptr::null_mut(),
                std::ptr::null_mut(),
                buf.as_mut_ptr(),
                buf.len() as u32,
            )
        };
        if ok == 0 {
            return Err(std::io::Error::last_os_error().into());
        }
        let len = buf.iter().position(|x| *x == 0).unwrap_or(buf.len());
        Ok(matches!(
            String::from_utf16(&buf[..len])?.as_str(),
            "NTFS" | "ReFS"
        ))
    }
    pub(super) fn supports_target(path: &Path) -> Result<bool> {
        if !local_drive(path) {
            return Ok(false);
        }
        no_alias(path)?;
        let dir = open(path, READ_ATTRS, SHARE_READ | SHARE_WRITE | SHARE_DELETE)?;
        supported_fs(&dir)
    }
    fn no_alias(path: &Path) -> Result<()> {
        ensure!(local_drive(path), "Not a local absolute Windows path");
        for ancestor in path.ancestors() {
            if ancestor.as_os_str().is_empty() || !ancestor.is_absolute() {
                continue;
            }
            let m = fs::symlink_metadata(ancestor)?;
            ensure!(
                m.file_attributes() & ATTR_REPARSE == 0,
                "Aliased stage or journal ancestor"
            );
        }
        Ok(())
    }
    fn open(path: &Path, access: u32, share: u32) -> Result<File> {
        Ok(OpenOptions::new()
            .access_mode(access)
            .share_mode(share)
            .custom_flags(OPEN_REPARSE | BACKUP)
            .open(path)?)
    }
    pub(super) fn physical_directory(path: &Path) -> Result<PathBuf> {
        no_alias(path)?;
        let f = open(path, READ_ATTRS, SHARE_READ | SHARE_WRITE | SHARE_DELETE)?;
        identity(&f, true)?;
        ensure!(
            supported_fs(&f)?,
            "Unsupported filesystem for stable identity"
        );
        let actual = final_path(&f)?;
        no_alias(&actual)?;
        Ok(actual)
    }
    fn exact_directory(path: &Path, delete: bool) -> Result<(File, Identity)> {
        no_alias(path)?;
        let f = open(
            path,
            READ_ATTRS | if delete { DELETE } else { 0 },
            SHARE_READ | SHARE_WRITE,
        )?;
        let (id, _) = identity(&f, true)?;
        ensure!(final_path(&f)? == path, "Directory moved or aliased");
        ensure!(
            supported_fs(&f)?,
            "Unsupported filesystem for stable identity"
        );
        Ok((f, id))
    }
    pub(super) fn open_metadata(path: &Path) -> Result<File> {
        no_alias(path)?;
        let f = open(path, READ | READ_ATTRS, SHARE_READ)?;
        identity(&f, false)?;
        ensure!(final_path(&f)? == path, "Metadata moved or aliased");
        Ok(f)
    }
    pub(super) fn create_lease(path: &Path) -> Result<File> {
        let f = OpenOptions::new()
            .read(true)
            .write(true)
            .create_new(true)
            .share_mode(SHARE_READ | SHARE_WRITE)
            .custom_flags(OPEN_REPARSE)
            .open(path)?;
        identity(&f, false)?;
        ensure!(final_path(&f)? == path, "Lease moved");
        Ok(f)
    }
    pub(super) fn open_old_lease(path: &Path) -> Result<File> {
        no_alias(path)?;
        let f = open(path, READ | WRITE | READ_ATTRS, SHARE_READ | SHARE_WRITE)?;
        identity(&f, false)?;
        ensure!(final_path(&f)? == path, "Lease moved");
        Ok(f)
    }
    fn manifest_payload(
        epoch: Uuid,
        directory: &Identity,
        lease: &File,
        manifest: &File,
    ) -> Result<Vec<u8>> {
        let (lease, len) = identity(lease, false)?;
        ensure!(len == 0, "Unexpected lease contents");
        let mut payload = b"KAZERJ02/epoch/".to_vec();
        payload.extend_from_slice(epoch.as_bytes());
        put_id(&mut payload, directory);
        put_id(&mut payload, &lease);
        put_id(&mut payload, &identity(manifest, false)?.0);
        Ok(payload)
    }
    pub(super) fn write_manifest(
        dir: &Path,
        lease: &File,
        epoch: Uuid,
        key: &[u8; 32],
    ) -> Result<()> {
        let (_directory, id) = exact_directory(dir, false)?;
        let path = dir.join("epoch");
        let mut manifest = OpenOptions::new()
            .read(true)
            .write(true)
            .create_new(true)
            .share_mode(0)
            .custom_flags(OPEN_REPARSE)
            .open(&path)?;
        ensure!(final_path(&manifest)? == path, "Manifest moved");
        let bytes = seal(key, manifest_payload(epoch, &id, lease, &manifest)?);
        manifest.write_all(&bytes)?;
        manifest.sync_all()?;
        Ok(())
    }
    pub(super) fn verify_manifest(
        dir: &Path,
        lease: &File,
        epoch: Uuid,
        payload: &[u8],
    ) -> Result<()> {
        let (_directory, id) = exact_directory(dir, false)?;
        let manifest = open_metadata(&dir.join("epoch"))?;
        ensure!(
            payload == manifest_payload(epoch, &id, lease, &manifest)?,
            "Epoch identity changed"
        );
        Ok(())
    }
    pub(super) fn retire_empty_epoch(
        dir: &Path,
        lease: File,
        epoch: Uuid,
        sealed: &[u8],
        key: &[u8; 32],
    ) -> Result<()> {
        // A retained record, stray marker or unfamiliar entry keeps the
        // complete epoch. Limit the second listing to its two known children.
        let (directory, id) = exact_directory(dir, true)?;
        let mut entries = fs::read_dir(dir)?;
        let (Some(a), Some(b), None) = (entries.next(), entries.next(), entries.next()) else {
            return Ok(());
        };
        let names = [a?.file_name(), b?.file_name()];
        if !names.contains(&OsString::from("epoch")) || !names.contains(&OsString::from("lease")) {
            return Ok(());
        }
        drop(entries);
        // The first lock is shareable with a live writer for the liveness
        // check. Reacquire exclusively and authenticate all three deletion
        // handles together before retiring any metadata.
        drop(lease);
        let lease_path = dir.join("lease");
        let manifest_path = dir.join("epoch");
        let lease = open(&lease_path, READ | WRITE | DELETE, 0)?;
        lease
            .try_lock()
            .map_err(|_| anyhow::anyhow!("Epoch busy"))?;
        let mut manifest = open(&manifest_path, READ | DELETE, 0)?;
        ensure!(
            final_path(&lease)? == lease_path
                && final_path(&manifest)? == manifest_path
                && seal(key, manifest_payload(epoch, &id, &lease, &manifest)?) == sealed,
            "Epoch identity changed"
        );
        let mut bytes = Vec::new();
        (&mut manifest).take(193).read_to_end(&mut bytes)?;
        ensure!(bytes == sealed, "Epoch manifest changed");
        delete_exact(&manifest)?;
        delete_exact(&lease)?;
        drop(manifest);
        drop(lease);
        delete_exact(&directory)
    }
    fn delete_exact(f: &File) -> Result<()> {
        let d = Disposition { delete_file: 1 };
        // SAFETY: valid FILE_DISPOSITION_INFO (BOOLEAN), on an owned handle
        // opened with DELETE access. No path re-resolution or recursive delete.
        let ok = unsafe {
            SetFileInformationByHandle(
                f.as_raw_handle(),
                DISPOSITION_INFO,
                (&d as *const Disposition).cast(),
                std::mem::size_of::<Disposition>() as u32,
            )
        };
        if ok == 0 {
            return Err(std::io::Error::last_os_error().into());
        }
        Ok(())
    }
    pub(super) fn publisher_lease(path: &Path) -> Result<(File, Identity)> {
        no_alias(path)?;
        // A process-lifetime reader must not pin an otherwise unused profile.
        // The signed reservation binds this exact file, so replacing the lease
        // cannot authorize a collector holding a different lock.
        let lease = open(path, READ | READ_ATTRS, SHARE_READ | SHARE_DELETE)?;
        let (id, len) = identity(&lease, false)?;
        ensure!(
            len == 0 && final_path(&lease)? == path,
            "Unexpected reservation lease"
        );
        lease.try_lock_shared()?;
        Ok((lease, id))
    }

    pub(super) fn clipboard_object(
        path: &Path,
        dir: bool,
        remove: bool,
    ) -> Result<(File, Identity, u64, i64)> {
        if dir {
            let (handle, id) = exact_directory(path, remove)?;
            return Ok((handle, id, 0, 0));
        }
        no_alias(path)?;
        let file = open(
            path,
            READ | READ_ATTRS | if remove { DELETE } else { 0 },
            if remove { 0 } else { SHARE_READ },
        )?;
        let (id, size) = identity(&file, false)?;
        ensure!(final_path(&file)? == path, "Clipboard object moved");
        let basic: Basic = info(&file, BASIC_INFO)?;
        Ok((file, id, size, basic.changed))
    }

    pub(super) fn remove_clipboard_object(file: &File, _: &Path, _: bool) -> Result<()> {
        delete_exact(file)
    }

    pub(super) fn remove_metadata(path: &Path) -> Result<()> {
        no_alias(path)?;
        let f = open(path, READ_ATTRS | DELETE, SHARE_READ)?;
        identity(&f, false)?;
        ensure!(final_path(&f)? == path, "Metadata moved");
        delete_exact(&f)
    }
    pub(super) fn create_stage(
        parent: &Path,
        id: Uuid,
        filename: &str,
    ) -> Result<(Identity, Identity, Identity, PathBuf)> {
        let (_parent, parent_id) = exact_directory(parent, false)?;
        let dir = parent.join(stage_name(id));
        fs::create_dir(&dir)?;
        let (_directory, directory_id) = exact_directory(&dir, false)?;
        let path = dir.join(filename);
        let f = OpenOptions::new()
            .read(true)
            .write(true)
            .create_new(true)
            .share_mode(SHARE_READ)
            .custom_flags(OPEN_REPARSE)
            .open(&path)?;
        let (file_id, size) = identity(&f, false)?;
        ensure!(
            size == 0 && final_path(&f)? == path,
            "New stage does not match"
        );
        ensure!(
            parent_id.volume == directory_id.volume && directory_id.volume == file_id.volume,
            "Stage changed volumes"
        );
        f.sync_all()?;
        Ok((parent_id, directory_id, file_id, path))
    }
    fn absent(path: &Path) -> Result<bool> {
        match fs::symlink_metadata(path) {
            Ok(_) => Ok(false),
            Err(e) if e.kind() == ErrorKind::NotFound => Ok(true),
            Err(e) => Err(e.into()),
        }
    }
    fn expected_parent(r: &Record) -> Result<(PathBuf, File)> {
        let parent = PathBuf::from(&r.parent);
        let (f, id) = exact_directory(&parent, false)?;
        ensure!(id == r.parent_id, "Parent identity changed");
        Ok((parent, f))
    }
    fn checked_stage(
        r: &Record,
        access: u32,
        remove_directory: bool,
    ) -> Result<(File, File, File, u64)> {
        let (parent, parent_handle) = expected_parent(r)?;
        let dir = parent.join(stage_name(r.id));
        let (directory_handle, directory_id) = exact_directory(&dir, remove_directory)?;
        ensure!(directory_id == r.directory_id, "Stage directory changed");
        let path = dir.join(&r.filename);
        no_alias(&path)?;
        let file = open(&path, READ_ATTRS | access, SHARE_READ)?;
        let (id, size) = identity(&file, false)?;
        ensure!(
            id == r.file_id && final_path(&file)? == path,
            "Receive target changed"
        );
        Ok((parent_handle, directory_handle, file, size))
    }
    pub(super) fn open_writer(r: &Record) -> Result<File> {
        let (_parent, _dir, file, _) = checked_stage(r, WRITE, false)?;
        file.set_len(0)?;
        Ok(file)
    }

    fn rename_exclusive(file: &File, to: &Path) -> std::io::Result<()> {
        use windows_sys::Win32::Storage::FileSystem::{FILE_RENAME_INFO, FileRenameInfo};
        let name: Vec<u16> = to.as_os_str().encode_wide().collect();
        let bytes = std::mem::size_of_val(name.as_slice());
        let capacity = std::mem::size_of::<FILE_RENAME_INFO>() + bytes;
        let mut storage = vec![0usize; capacity.div_ceil(std::mem::size_of::<usize>())];
        let info = storage.as_mut_ptr().cast::<FILE_RENAME_INFO>();
        // SAFETY: storage is pointer-aligned, large enough for the header,
        // UTF-16 path and terminator. Zeroed flags leave ReplaceIfExists false.
        // Both the allocation and the verified DELETE handle outlive this call.
        let ok = unsafe {
            (*info).FileNameLength = bytes as u32;
            let dst = std::ptr::addr_of_mut!((*info).FileName).cast::<u16>();
            std::ptr::copy_nonoverlapping(name.as_ptr(), dst, name.len());
            SetFileInformationByHandle(
                file.as_raw_handle(),
                FileRenameInfo,
                info.cast(),
                capacity as u32,
            )
        };
        if ok == 0 {
            Err(std::io::Error::last_os_error())
        } else {
            Ok(())
        }
    }
    pub(super) fn publish(r: &Record) -> Result<String> {
        let (_parent, dir, file, size) = checked_stage(r, DELETE, true)?;
        ensure!(size == r.expected, "Verified receive size changed");
        let parent = Path::new(&r.parent);
        let name = &r.filename;
        let split = name.rfind('.').filter(|i| *i > 0).unwrap_or(name.len());
        let (stem, extension) = name.split_at(split);
        for n in 1..=10000 {
            let to = if n == 1 {
                parent.join(name)
            } else {
                parent.join(format!("{stem} ({n}){extension}"))
            };
            let path = to.to_str().context("Non-Unicode destination")?;
            match rename_exclusive(&file, &to) {
                Ok(()) => {
                    drop(file);
                    // Deleting this exact handle fails for a non-empty directory.
                    if delete_exact(&dir).is_err() {
                        tracing::warn!("Could not remove empty staging directory");
                    }
                    return Ok(path.strip_prefix(r"\\?\").unwrap_or(path).to_owned());
                }
                Err(e) if e.kind() == ErrorKind::AlreadyExists => continue,
                Err(e)
                    if e.kind() == ErrorKind::PermissionDenied
                        && fs::symlink_metadata(&to).is_ok() =>
                {
                    continue;
                }
                Err(e) => return Err(e.into()),
            }
        }
        bail!("Could not find a free file name")
    }
    pub(super) fn stage_absent(r: &Record) -> Result<bool> {
        let (parent, _handle) = expected_parent(r)?;
        absent(&parent.join(stage_name(r.id)))
    }
    pub(super) fn recover_stage(r: &Record, failed: bool) -> Result<Action> {
        let (parent, _parent) = expected_parent(r)?;
        let dir = parent.join(stage_name(r.id));
        if absent(&dir)? {
            return Ok(Action::Absent);
        }
        let (directory_handle, id) = exact_directory(&dir, true)?;
        ensure!(id == r.directory_id, "Stage directory identity changed");
        // Exactly one registered direct child, or preserve everything.
        let mut entries = fs::read_dir(&dir)?;
        let first = entries.next().transpose()?;
        if first.as_ref().map(|e| e.file_name()) != Some(OsString::from(&r.filename))
            || entries.next().is_some()
        {
            return Ok(Action::Retain);
        }
        drop(entries);
        let path = dir.join(&r.filename);
        no_alias(&path)?;
        // Deny writes/deletes/replacement while checking and marking deletion.
        let f = open(&path, READ_ATTRS | DELETE, SHARE_READ)?;
        let (id, size) = identity(&f, false)?;
        ensure!(
            id == r.file_id && final_path(&f)? == path,
            "Original file identity changed"
        );
        if !eligible(r, failed, size) {
            return Ok(Action::Retain);
        }
        delete_exact(&f)?;
        drop(f);
        if !absent(&path)? {
            return Ok(Action::Retain);
        }
        if fs::read_dir(&dir)?.next().is_some() {
            return Ok(Action::Retain);
        }
        // The filesystem itself refuses nonempty directory deletion, even
        // if another actor creates an entry between listing and this call.
        delete_exact(&directory_handle)?;
        drop(directory_handle);
        if absent(&dir)? {
            Ok(Action::Removed)
        } else {
            Ok(Action::Retain)
        }
    }
}
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn authentication_and_strict_format() {
        // RFC 4231 test case 1 with a zero-padded key.
        let mut key = [0u8; 32];
        key[..20].fill(0x0b);
        let expected = "b0344c61d8db38535ca8afceaf0bf12b881dc200c9833da726e9376c2e32cff7";
        let actual = auth(&key, b"Hi There")
            .iter()
            .map(|b| format!("{b:02x}"))
            .collect::<String>();
        assert_eq!(actual, expected);
        let id = Uuid::new_v4();
        let epoch = Uuid::new_v4();
        let identity = Identity {
            volume: 1,
            id: [2; 16],
            created: 3,
        };
        let parent = if cfg!(windows) { r"C:\Test" } else { "/test" };
        let r = Record {
            epoch,
            id,
            parent: parent.to_owned(),
            filename: "test.txt".into(),
            expected: 4,
            durable_write_contract: true,
            parent_id: identity.clone(),
            directory_id: identity.clone(),
            file_id: identity,
        };
        let bytes = encode(&key, &r).unwrap();
        assert_eq!(decode(&key, &bytes, epoch, id).unwrap().expected, 4);
        assert!(decode(&key, &bytes, Uuid::new_v4(), id).is_err());
        let mut changed = bytes.clone();
        changed[50] ^= 1;
        assert!(decode(&key, &changed, epoch, id).is_err());
        assert!(decode(&key, &bytes[..bytes.len() - 1], epoch, id).is_err());
        assert!(eligible(&r, false, 3));
        assert!(!eligible(&r, false, 4));
        assert!(!eligible(&r, false, 5));
        assert!(eligible(&r, true, 4));
        let mut unknown = r.clone();
        unknown.durable_write_contract = false;
        assert!(!eligible(&unknown, false, 0));
        let mut zero = r.clone();
        zero.expected = 0;
        assert!(!eligible(&zero, false, 0));
        for name in [
            "..",
            "a/b",
            r"a\b",
            "x:ads",
            "CON.txt",
            "COM¹",
            "LPT2.txt",
            "a.",
            ".KAZE-RECEIVE-fake",
            "bad\0name",
        ] {
            assert!(!safe_filename(name), "{name}");
        }
        assert!(safe_filename("音乐.mp3"));
    }

    #[cfg(not(windows))]
    #[test]
    fn unsupported_never_touches_path() {
        let root = std::env::temp_dir()
            .join(format!("journal-unsupported-{}", Uuid::new_v4()))
            .join(ROOT_NAME);
        let s = root.to_string_lossy().into_owned();
        assert!(journal_recover(s.clone()).unwrap().unsupported);
        assert!(journal_create_local_stage(s.clone(), s, "a".into(), 4, true).is_err());
        assert!(!root.exists());
    }

    #[cfg(windows)]
    mod windows {
        use super::*;
        use std::{
            process::{Child, Command},
            thread,
            time::{Duration, Instant},
        };
        const CHILD_ENV: &str = "KAZE_JOURNAL_SYNTHETIC_FIXTURE";
        fn path_str(p: &Path) -> String {
            p.to_str().unwrap().to_owned()
        }
        fn create(
            base: &Path,
            name: &str,
            expected: u64,
            bytes: &[u8],
            durable: bool,
            mark: Option<Marker>,
        ) -> JournalStage {
            let root = path_str(&base.join("private").join(ROOT_NAME));
            let stage = journal_create_local_stage(
                root.clone(),
                path_str(&base.join("destination")),
                name.into(),
                expected,
                durable,
            )
            .unwrap();
            fs::write(&stage.path, bytes).unwrap();
            match mark {
                Some(Marker::Verified) => {
                    journal_mark_verified(root, stage.record_id.clone()).unwrap()
                }
                Some(Marker::Failed) => journal_mark_failed(root, stage.record_id.clone()).unwrap(),
                None => (),
            }
            stage
        }
        // Normal direct invocation does nothing; the parent test launches
        // this exact test as a separate fixture process with a real lease.
        #[test]
        fn child_fixture() {
            let Some(base) = std::env::var_os(CHILD_ENV).map(PathBuf::from) else {
                return;
            };
            let root = path_str(&base.join("private").join(ROOT_NAME));
            create(&base, "partial", 10, b"short", true, None);
            create(&base, "unknown-contract", 10, b"short", false, None);
            create(&base, "full", 4, b"full", true, None);
            create(
                &base,
                "verified",
                10,
                b"short",
                true,
                Some(Marker::Verified),
            );
            create(&base, "failed", 4, b"full", false, Some(Marker::Failed));
            create(&base, "zero", 0, b"", true, None);
            create(&base, "replace", 10, b"short", true, None);
            create(&base, "hardlink", 10, b"short", true, None);
            create(&base, "sibling", 10, b"short", true, None);
            create(&base, "corrupt", 10, b"short", true, None);
            create(&base, "moved-dir", 10, b"short", true, None);
            let finished = create(&base, "published", 4, b"done", true, Some(Marker::Verified));
            journal_publish(finished).unwrap();
            let collision = base.join("destination").join("相片.PNG");
            fs::write(&collision, b"existing").unwrap();
            let retry = create(&base, "相片.PNG", 4, b"old partial data", true, None);
            let mut file = open_writer(&retry, 4).unwrap();
            assert_eq!(file.metadata().unwrap().len(), 0);
            file.write_all(b"done").unwrap();
            file.sync_all().unwrap();
            drop(file);
            let path = journal_publish(retry).unwrap();
            assert!(path.ends_with("相片 (2).PNG"));
            assert_eq!(fs::read(path).unwrap(), b"done");
            assert_eq!(fs::read(collision).unwrap(), b"existing");

            let replaced = create(&base, "retry.bin", 5, b"part", true, None);
            fs::rename(&replaced.path, base.join("moved")).unwrap();
            fs::write(&replaced.path, b"other").unwrap();
            assert!(open_writer(&replaced, 5).is_err());
            assert!(journal_discard_failed(root.clone(), replaced.record_id).is_err());
            assert_eq!(fs::read(replaced.path).unwrap(), b"other");
            // Same OS process can never recover its own generation.
            let own = journal_recover(root).unwrap();
            assert_eq!(own.removed, 0);
            assert_eq!(own.skipped_live, 1);
            fs::write(base.join("ready"), b"ready").unwrap();
            let until = Instant::now() + Duration::from_secs(30);
            while !base.join("release").exists() && Instant::now() < until {
                thread::sleep(Duration::from_millis(20));
            }
        }
        struct Fixture {
            base: PathBuf,
            child: Option<Child>,
        }
        impl Drop for Fixture {
            fn drop(&mut self) {
                if let Some(child) = self.child.as_mut() {
                    let _ = child.kill();
                    let _ = child.wait();
                }
                // Only the freshly created test fixture, never app data.
                let temp = fs::canonicalize(std::env::temp_dir()).unwrap();
                if let Ok(path) = fs::canonicalize(&self.base) {
                    if path.parent() == Some(temp.as_path())
                        && path.file_name().is_some_and(|v| {
                            v.to_string_lossy().starts_with("kaze-journal-synthetic-")
                        })
                    {
                        let _ = fs::remove_dir_all(path);
                    }
                }
            }
        }
        fn locate(destination: &Path, name: &str) -> PathBuf {
            fs::read_dir(destination)
                .unwrap()
                .flatten()
                .map(|e| e.path().join(name))
                .find(|p| p.is_file())
                .unwrap()
        }
        #[test]
        fn bounded_recovery_reclaims_only_authenticated_idle_epochs() -> Result<()> {
            let base = fs::canonicalize(std::env::temp_dir())?
                .join(format!("kaze-journal-empty-{}", Uuid::new_v4()));
            fs::create_dir(&base)?;
            let root = journal_root(&path_str(&base.join(ROOT_NAME)))?;
            let location = path_str(&root);
            let empty = (0..6)
                .map(|_| new_epoch(&root).map(|e| e.dir))
                .collect::<Result<Vec<_>>>()?;
            // One root item, its two files and possibly the key fit per pass.
            assert!(recover_epochs(location.clone(), 4)?.scan_limit);
            for _ in 1..empty.len() {
                recover_epochs(location.clone(), 4)?;
            }
            assert!(empty.iter().all(|dir| !dir.exists()));

            let live = new_epoch(&root)?;
            let busy = live.dir.clone();
            let unknown = new_epoch(&root)?.dir;
            fs::write(unknown.join("extra"), b"keep")?;
            let replaced = new_epoch(&root)?.dir;
            fs::rename(replaced.join("lease"), base.join("original"))?;
            fs::write(replaced.join("lease"), [])?;
            let old = new_epoch(&root)?;
            let legacy = old.dir.clone();
            fs::write(legacy.join("epoch"), seal(&old.key, epoch_payload(old.id)))?;
            drop(old);
            let report = journal_recover(location.clone())?;
            assert_eq!(report.skipped_live, 1);
            assert_eq!(report.invalid, 1);
            assert!(busy.join("lease").exists());
            drop(live);
            journal_recover(location)?;
            assert!(!busy.exists());
            assert_eq!(fs::read(unknown.join("extra"))?, b"keep");
            fs::remove_file(unknown.join("extra"))?;
            for dir in [legacy, unknown, replaced] {
                fs::remove_file(dir.join("epoch"))?;
                fs::remove_file(dir.join("lease"))?;
                fs::remove_dir(dir)?;
            }
            fs::remove_file(base.join("original"))?;
            fs::remove_file(root.join("key-v1"))?;
            fs::remove_dir(root)?;
            fs::remove_dir(base)?;
            Ok(())
        }
        #[test]
        fn actual_dead_epoch_recovery_preserves_ambiguous_and_unknown() {
            let base =
                std::env::temp_dir().join(format!("kaze-journal-synthetic-{}", Uuid::new_v4()));
            fs::create_dir(&base).unwrap();
            let mut fixture = Fixture {
                base: base.clone(),
                child: None,
            };
            let private = base.join("private");
            let destination = base.join("destination");
            fs::create_dir(&private).unwrap();
            fs::create_dir(&destination).unwrap();
            let root = path_str(&private.join(ROOT_NAME));
            let child = Command::new(std::env::current_exe().unwrap())
                .args([
                    "--exact",
                    "api::receive_journal::tests::windows::child_fixture",
                    "--nocapture",
                ])
                .env(CHILD_ENV, &base)
                .spawn()
                .unwrap();
            fixture.child = Some(child);
            let until = Instant::now() + Duration::from_secs(20);
            while !base.join("ready").exists() {
                assert!(Instant::now() < until, "Child did not create fixture");
                assert!(
                    fixture
                        .child
                        .as_mut()
                        .unwrap()
                        .try_wait()
                        .unwrap()
                        .is_none(),
                    "Child failed"
                );
                thread::sleep(Duration::from_millis(20));
            }
            let names = [
                "partial",
                "unknown-contract",
                "full",
                "verified",
                "failed",
                "zero",
                "replace",
                "hardlink",
                "sibling",
                "corrupt",
                "moved-dir",
            ];
            let paths = names
                .iter()
                .map(|n| (*n, locate(&destination, n)))
                .collect::<HashMap<_, _>>();
            let live = journal_recover(root.clone()).unwrap();
            assert_eq!(live.removed, 0);
            assert_eq!(live.skipped_live, 1);
            for p in paths.values() {
                assert!(p.exists())
            }
            fs::write(base.join("release"), b"release").unwrap();
            assert!(fixture.child.as_mut().unwrap().wait().unwrap().success());
            fixture.child = None;

            // Existing unknown destination data and an unindexed lookalike.
            let unknown = destination.join("unknown.txt");
            fs::write(&unknown, b"do not touch").unwrap();
            let lookalike = destination.join(format!("{STAGE_PREFIX}unknown"));
            fs::create_dir(&lookalike).unwrap();
            fs::write(lookalike.join("old"), b"old").unwrap();
            // New object at the recorded path: identity must not match.
            let replace = &paths["replace"];
            fs::rename(replace, destination.join("original-replace")).unwrap();
            fs::write(replace, b"new").unwrap();
            // Hardlinks and additional unknown children are not eligible.
            fs::hard_link(&paths["hardlink"], destination.join("hardlink-copy")).unwrap();
            fs::write(paths["sibling"].parent().unwrap().join("extra"), b"extra").unwrap();
            let moved = &paths["moved-dir"];
            fs::rename(moved.parent().unwrap(), destination.join("original-stage")).unwrap();
            fs::create_dir(moved.parent().unwrap()).unwrap();
            fs::write(moved, b"replacement-directory").unwrap();
            // Existing index authentication failure must preserve its file.
            let id = paths["corrupt"]
                .parent()
                .unwrap()
                .file_name()
                .unwrap()
                .to_str()
                .unwrap()
                .strip_prefix(STAGE_PREFIX)
                .unwrap();
            let epoch = fs::read_dir(private.join(ROOT_NAME))
                .unwrap()
                .flatten()
                .find(|e| e.file_name().to_string_lossy().starts_with("epoch-"))
                .unwrap()
                .path();
            let record = epoch.join(format!("{id}.record"));
            let mut data = fs::read(&record).unwrap();
            data[50] ^= 1;
            fs::write(record, data).unwrap();

            let result = journal_recover(root.clone()).unwrap();
            assert_eq!(result.removed, 2, "{result:?}");
            assert!(!paths["partial"].exists());
            assert!(!paths["failed"].exists());
            for n in [
                "unknown-contract",
                "full",
                "verified",
                "zero",
                "replace",
                "hardlink",
                "sibling",
                "corrupt",
                "moved-dir",
            ] {
                assert!(paths[n].exists(), "{n}");
            }
            assert_eq!(fs::read(replace).unwrap(), b"new");
            assert_eq!(fs::read(&unknown).unwrap(), b"do not touch");
            assert_eq!(fs::read(lookalike.join("old")).unwrap(), b"old");
            assert_eq!(fs::read(destination.join("published")).unwrap(), b"done");
            let second = journal_recover(root).unwrap();
            assert_eq!(second.removed, 0);
        }
    }
}
