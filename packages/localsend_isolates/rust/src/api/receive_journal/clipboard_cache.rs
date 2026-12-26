//! Local retention receipts for verified clipboard publications. Peer metadata
//! can request delivery but supplies neither a deletion path nor a deadline.
use super::{
    Identity, MAX_SCAN, Reader, STAGE_PREFIX, create_record, missing, parse_id, put_id, put_str,
    read_key, safe_filename, seal, unseal,
};
use anyhow::{Context, Result, ensure};
use flutter_rust_bridge::frb;
use std::{
    collections::HashMap,
    fs,
    io::{ErrorKind, Read},
    path::{Path, PathBuf},
    sync::OnceLock,
    time::{Duration, SystemTime, UNIX_EPOCH},
};
use uuid::Uuid;

#[cfg(windows)]
use super::platform::{
    clipboard_object as object, physical_directory, remove_clipboard_object as remove,
};
#[cfg(unix)]
use unix::{object, physical_directory, remove};

const ROOT: &str = "kaze-clipboard-v1";
const LIFETIME: Duration = Duration::from_secs(24 * 60 * 60);
const MAGIC: &[u8; 8] = b"KAZECB01";
const COMMITTED: &[u8; 8] = b"KAZECB02";
const PENDING: &[u8; 8] = b"KAZECP01";
const MAX_RECEIPT: u64 = 2048;
const RESERVATION_LEASE: &str = "reservations-v2.lock";

// A process holds a single shared lock regardless of how many batches it
// receives. A concurrent startup may reap empty reservations only when no
// process has a publisher. Existing file receipts expire independently.
struct Publisher {
    inbox: PathBuf,
    identity: Identity,
    _lease: fs::File,
}

fn publisher_identity<'a>(
    inbox: &Path,
    publisher: &'a OnceLock<Publisher>,
) -> Result<&'a Identity> {
    if let Some(owner) = publisher.get() {
        ensure!(owner.inbox == inbox, "Clipboard storage changed");
        return Ok(&owner.identity);
    }
    let path = inbox.join(RESERVATION_LEASE);
    match fs::OpenOptions::new()
        .create_new(true)
        .write(true)
        .open(&path)
    {
        Ok(_) => {}
        Err(e) if e.kind() == ErrorKind::AlreadyExists => {}
        Err(e) => return Err(e.into()),
    }
    #[cfg(windows)]
    let (lease, identity) = super::platform::publisher_lease(&path)?;
    #[cfg(unix)]
    let (lease, identity) = {
        let (lease, identity, len, _) = object(&path, false, false)?;
        ensure!(len == 0, "Unexpected reservation lease");
        unix::try_lock(&lease, libc::LOCK_SH)?;
        (lease, identity)
    };
    let owner = publisher.get_or_init(|| Publisher {
        inbox: inbox.to_owned(),
        identity,
        _lease: lease,
    });
    ensure!(owner.inbox == inbox, "Clipboard storage changed");
    Ok(&owner.identity)
}

fn directory(parent: &Path, name: &str, create: bool) -> Result<PathBuf> {
    let path = parent.join(name);
    if create
        && let Err(e) = fs::create_dir(&path)
        && e.kind() != ErrorKind::AlreadyExists
    {
        return Err(e.into());
    }
    physical_directory(&path)
}

fn cache(root: &str, create: bool) -> Result<PathBuf> {
    let path = Path::new(root);
    ensure!(
        path.is_absolute() && path.file_name().is_some_and(|n| n == ROOT),
        "Invalid cache"
    );
    directory(
        &physical_directory(path.parent().context("Missing support directory")?)?,
        ROOT,
        create,
    )
}

fn batch(id: &str) -> Result<Uuid> {
    let uuid = Uuid::parse_str(id)?;
    ensure!(
        uuid.get_version_num() == 4 && uuid.to_string() == id,
        "Invalid local batch"
    );
    Ok(uuid)
}

fn display(path: &Path) -> Result<String> {
    let path = path.to_str().context("Non-Unicode clipboard path")?;
    #[cfg(windows)]
    let path = path.strip_prefix(r"\\?\").unwrap_or(path);
    Ok(path.to_owned())
}

/// One fresh directory per locally generated receive batch.
pub fn clipboard_reserve(root: String, batch_id: String) -> Result<String> {
    static PUBLISHER: OnceLock<Publisher> = OnceLock::new();
    reserve(&root, &batch_id, &PUBLISHER)
}

fn reserve(root: &str, batch_id: &str, publisher: &OnceLock<Publisher>) -> Result<String> {
    let id = batch(batch_id)?;
    let root = cache(root, true)?;
    let key = read_key(&root)?;
    let inbox = directory(&root, "inbox", true)?;
    // Losing the optional lease must not prevent publication or 24-hour
    // expiry. Such a reservation retains the original, non-reapable format.
    let owner = publisher_identity(&inbox, publisher).ok();
    let dir = inbox.join(batch_id);
    fs::create_dir(&dir)?;
    let (_handle, parent, _, _) = object(&dir, true, false)?;
    create_record(
        &dir.with_extension("batch"),
        &reservation(&key, id, &parent, owner),
    )?;
    display(&dir)
}

fn reservation(key: &[u8; 32], id: Uuid, parent: &Identity, owner: Option<&Identity>) -> Vec<u8> {
    let mut bytes = if owner.is_some() {
        b"KAZECR02"
    } else {
        b"KAZECR01"
    }
    .to_vec();
    bytes.extend_from_slice(id.as_bytes());
    put_id(&mut bytes, parent);
    if let Some(owner) = owner {
        put_id(&mut bytes, owner);
    }
    seal(key, bytes)
}

fn verify_reservation(
    key: &[u8; 32],
    bytes: &[u8],
    id: Uuid,
    parent: &Identity,
) -> Result<Option<Identity>> {
    let mut reader = Reader(unseal(key, bytes)?);
    let version = reader.take(8)?;
    ensure!(
        reader.take(16)? == id.as_bytes() && &reader.identity()? == parent,
        "Unreserved clipboard directory"
    );
    let owner = match version {
        b"KAZECR01" => None,
        b"KAZECR02" => Some(reader.identity()?),
        _ => anyhow::bail!("Unknown reservation"),
    };
    ensure!(reader.0.is_empty(), "Invalid reservation");
    Ok(owner)
}

fn read_marker(path: &Path, delete: bool) -> Result<(fs::File, Vec<u8>)> {
    let (marker, _, len, _) = object(path, false, delete)?;
    ensure!(len <= MAX_RECEIPT, "Oversized receipt");
    let mut bytes = Vec::new();
    (&marker).take(MAX_RECEIPT + 1).read_to_end(&mut bytes)?;
    ensure!(bytes.len() as u64 == len, "Receipt changed");
    Ok((marker, bytes))
}

fn leaf(path: &Path) -> Result<&str> {
    path.file_name()
        .and_then(|s| s.to_str())
        .context("Invalid clipboard name")
}

// Renaming changes ctime. Until the post-rename receipt exists, bind the
// verified bytes and modification time as well as the physical file identity.
fn contents(mut handle: &fs::File, size: u64) -> Result<[u8; 32]> {
    ensure!(size <= 128 * 1024 * 1024, "Oversized clipboard file");
    let mut digest = ring::digest::Context::new(&ring::digest::SHA256);
    let mut buffer = [0; 64 * 1024];
    let mut count = 0;
    loop {
        let n = handle.read(&mut buffer)?;
        if n == 0 {
            break;
        }
        count += n as u64;
        ensure!(count <= size, "Clipboard file grew");
        digest.update(&buffer[..n]);
    }
    ensure!(count == size, "Short clipboard file");
    Ok(digest.finish().as_ref().try_into().expect("SHA-256 digest"))
}

fn modified(file: &fs::File) -> Result<i128> {
    Ok(
        match file.metadata()?.modified()?.duration_since(UNIX_EPOCH) {
            Ok(d) => d.as_nanos() as i128,
            Err(e) => -(e.duration().as_nanos() as i128),
        },
    )
}

/// Capture the private stage before publication. A replacement at the
/// destination must never be enrolled as the file Kaze produced.
pub fn clipboard_stage_proof(path: String) -> Result<Vec<u8>> {
    let path = Path::new(&path);
    let stage = physical_directory(path.parent().context("Missing stage directory")?)?;
    let name = leaf(path)?;
    ensure!(
        leaf(&stage)?.starts_with(STAGE_PREFIX) && safe_filename(name),
        "Invalid clipboard stage"
    );
    let dir = stage.parent().context("Missing clipboard batch")?;
    let batch = batch(leaf(dir)?)?;
    let inbox = dir.parent().context("Missing inbox")?;
    let root = cache(&display(inbox.parent().context("Missing cache")?)?, false)?;
    ensure!(directory(&root, "inbox", false)? == inbox, "Wrong inbox");
    let (_parent, parent, _, _) = object(dir, true, false)?;
    let (_, reserved) = read_marker(&dir.with_extension("batch"), false)?;
    let key = read_key(&root)?;
    verify_reservation(&key, &reserved, batch, &parent)?;
    let (handle, file, size, _) = object(&stage.join(name), false, false)?;
    let stamp = modified(&handle)?;
    let digest = contents(&handle, size)?;
    ensure!(modified(&handle)? == stamp, "Clipboard stage changed");
    let id = Uuid::new_v4();
    let mut bytes = PENDING.to_vec();
    bytes.extend_from_slice(id.as_bytes());
    bytes.extend_from_slice(batch.as_bytes());
    let started = u64::try_from(SystemTime::now().duration_since(UNIX_EPOCH)?.as_millis())?;
    bytes.extend_from_slice(&started.to_le_bytes());
    put_id(&mut bytes, &parent);
    put_id(&mut bytes, &file);
    bytes.extend_from_slice(&size.to_le_bytes());
    bytes.extend_from_slice(&stamp.to_le_bytes());
    bytes.extend_from_slice(&digest);
    put_str(&mut bytes, name)?;
    create_record(
        &root.join(format!("{}.pending", id.simple())),
        &seal(&key, bytes),
    )?;
    Ok(id.as_bytes().to_vec())
}

pub fn clipboard_record(
    root: String,
    batch_id: String,
    path: String,
    stage_proof: Vec<u8>,
) -> Result<ClipboardDeadline> {
    record(
        &root,
        &batch_id,
        Path::new(&path),
        &stage_proof,
        SystemTime::now(),
    )
}

fn record(
    root: &str,
    batch_id: &str,
    path: &Path,
    stage: &[u8],
    completed: SystemTime,
) -> Result<ClipboardDeadline> {
    let root = cache(root, false)?;
    let intent = Uuid::from_slice(stage)?;
    let batch = batch(batch_id)?;
    let received = u64::try_from(completed.duration_since(UNIX_EPOCH)?.as_millis())?;
    finish_pending(
        &root,
        &read_key(&root)?,
        intent,
        Some((batch, path, received)),
        None,
    )
}

// A live publisher knows the actual collision-safe name. After a restart only
// the signed destination is eligible. Never search for a moved file by name.
fn finish_pending(
    root: &Path,
    key: &[u8; 32],
    intent: Uuid,
    published: Option<(Uuid, &Path, u64)>,
    committed: Option<Uuid>,
) -> Result<ClipboardDeadline> {
    let pending = root.join(format!("{}.pending", intent.simple()));
    let (marker, bytes) = read_marker(&pending, true)?;
    let mut reader = Reader(unseal(key, &bytes)?);
    ensure!(
        reader.take(8)? == PENDING && reader.take(16)? == intent.as_bytes(),
        "Wrong pending receipt"
    );
    let id = Uuid::from_bytes(reader.array()?);
    let started = u64::from_le_bytes(reader.array()?);
    let parent = reader.identity()?;
    let file = reader.identity()?;
    let size = u64::from_le_bytes(reader.array()?);
    let stamp = i128::from_le_bytes(reader.array()?);
    let digest = reader.array::<32>()?;
    let original = reader.string(1024)?;
    ensure!(
        reader.0.is_empty() && safe_filename(&original),
        "Invalid pending receipt"
    );
    let inbox = directory(root, "inbox", false)?;
    let dir = inbox.join(id.to_string());
    if let Some(entry) = committed {
        // Interrupted after committing the receipt, before removing the intent.
        let receipt = root.join(format!("{}.owned", entry.simple()));
        let owned = read_receipt(key, &inbox, &receipt, entry, false)?;
        ensure!(
            owned.intent == Some(intent)
                && owned.parent == parent
                && owned.file == file
                && owned.len == size,
            "Conflicting receipt"
        );
        let _ = remove(&marker, &pending, false);
        return Ok(owned.deadline);
    }
    let (name, received) = if let Some((batch, path, received)) = published {
        ensure!(
            id == batch && physical_directory(path.parent().context("Missing batch")?)? == dir,
            "Wrong batch"
        );
        (leaf(path)?, received)
    } else {
        (original.as_str(), started)
    };
    ensure!(safe_filename(name), "Invalid clipboard name");
    let path = dir.join(name);
    let (_dir, actual, _, _) = object(&dir, true, false)?;
    ensure!(parent == actual, "Clipboard directory changed");
    let (handle, actual, len, changed) = object(&path, false, false)?;
    // Normal publication just moved this verified stage. Only an interrupted
    // publication has an unobserved interval requiring a second contents read.
    ensure!(
        file == actual
            && size == len
            && modified(&handle)? == stamp
            && (published.is_some() || contents(&handle, size)? == digest),
        "Clipboard publication changed"
    );
    // A torn final write must not occupy the only possible receipt name.
    // Each commit has a fresh ID and authenticates the intent it settled.
    let entry = Uuid::new_v4();
    let receipt = root.join(format!("{}.owned", entry.simple()));
    let mut bytes = COMMITTED.to_vec();
    bytes.extend_from_slice(entry.as_bytes());
    bytes.extend_from_slice(intent.as_bytes());
    bytes.extend_from_slice(id.as_bytes());
    bytes.extend_from_slice(&received.to_le_bytes());
    put_id(&mut bytes, &parent);
    put_id(&mut bytes, &file);
    bytes.extend_from_slice(&size.to_le_bytes());
    bytes.extend_from_slice(&changed.to_le_bytes());
    put_str(&mut bytes, name)?;
    create_record(&receipt, &seal(key, bytes))?;
    let _ = remove(&marker, &pending, false);
    ClipboardDeadline::new(entry, received, &path)
}

struct Receipt {
    marker: fs::File,
    intent: Option<Uuid>,
    deadline: ClipboardDeadline,
    parent: Identity,
    file: Identity,
    len: u64,
    changed: i64,
}

pub struct ClipboardDeadline {
    pub id: String,
    pub expires_at_ms: u64,
    pub path: String,
}

impl ClipboardDeadline {
    fn new(id: Uuid, received: u64, path: &Path) -> Result<Self> {
        Ok(Self {
            id: id.simple().to_string(),
            expires_at_ms: received.saturating_add(LIFETIME.as_millis() as u64),
            path: display(path)?,
        })
    }
}

fn read_receipt(
    key: &[u8; 32],
    inbox: &Path,
    receipt: &Path,
    id: Uuid,
    delete: bool,
) -> Result<Receipt> {
    let (marker, bytes) = read_marker(receipt, delete)?;
    let mut reader = Reader(unseal(key, &bytes)?);
    let version = reader.take(8)?;
    ensure!(reader.take(16)? == id.as_bytes(), "Wrong receipt");
    let intent = if version == COMMITTED {
        Some(Uuid::from_bytes(reader.array()?))
    } else {
        ensure!(version == MAGIC, "Unknown receipt");
        None
    };
    let batch = Uuid::from_bytes(reader.array()?);
    let received = u64::from_le_bytes(reader.array()?);
    let parent = reader.identity()?;
    let file = reader.identity()?;
    let len = u64::from_le_bytes(reader.array()?);
    let changed = i64::from_le_bytes(reader.array()?);
    let name = reader.string(1024)?;
    ensure!(
        reader.0.is_empty() && safe_filename(&name),
        "Invalid receipt"
    );
    let path = inbox.join(batch.to_string()).join(name);
    Ok(Receipt {
        marker,
        intent,
        deadline: ClipboardDeadline::new(id, received, &path)?,
        parent,
        file,
        len,
        changed,
    })
}

// An interrupted request may end before its first file has a deadline.
// Only inspect signed, direct reservation entries in the private inbox.
fn reap_empty_reservations(inbox: &Path, key: &[u8; 32]) -> Result<()> {
    let (lease, identity, len, _) = object(&inbox.join(RESERVATION_LEASE), false, false)?;
    ensure!(len == 0, "Unexpected reservation lease");
    #[cfg(windows)]
    lease.try_lock()?;
    #[cfg(unix)]
    unix::try_lock(&lease, libc::LOCK_EX)?;
    for entry in fs::read_dir(inbox)?.take(MAX_SCAN).flatten() {
        let name = entry.file_name();
        let Some(stem) = name.to_str().and_then(|s| s.strip_suffix(".batch")) else {
            continue;
        };
        let Ok(id) = batch(stem) else { continue };
        let marker = entry.path();
        let dir = inbox.join(stem);
        // A concurrent legacy publisher has no shared lock. Do not even
        // request delete access to its directory or its reservation.
        if !read_marker(&marker, false).is_ok_and(|(_, bytes)| bytes.starts_with(b"KAZECR02")) {
            continue;
        }
        let Ok((directory, parent, _, _)) = object(&dir, true, true) else {
            continue;
        };
        let Ok((handle, bytes)) = read_marker(&marker, true) else {
            continue;
        };
        if verify_reservation(key, &bytes, id, &parent)
            .is_ok_and(|owner| owner.as_ref() == Some(&identity))
            && fs::read_dir(&dir).is_ok_and(|mut children| children.next().is_none())
            && remove(&directory, &dir, true).is_ok()
        {
            drop(directory);
            if fs::symlink_metadata(&dir).is_err_and(|e| e.kind() == ErrorKind::NotFound) {
                let _ = remove(&handle, &marker, false);
            }
        }
    }
    Ok(())
}

/// Read the local receipt and reservation indexes on startup. Timers
/// thereafter target specific receipts without enumerating user folders.
pub fn clipboard_deadlines(root: String) -> Result<Vec<ClipboardDeadline>> {
    let root = match cache(&root, false) {
        Ok(root) => root,
        Err(e) if missing(&e) => return Ok(Vec::new()),
        Err(e) => return Err(e),
    };
    let key = read_key(&root)?;
    let inbox = directory(&root, "inbox", false)?;
    // A busy or unavailable process lease does not affect ordinary receipts.
    let _ = reap_empty_reservations(&inbox, &key);
    let mut deadlines = Vec::new();
    let mut committed = HashMap::new();
    let mut pending = Vec::new();
    let mut entries = fs::read_dir(&root)?;
    let mut complete = true;
    for entry in entries.by_ref().take(MAX_SCAN) {
        let Ok(entry) = entry else {
            complete = false;
            continue;
        };
        let name = entry.file_name();
        let Some(name) = name.to_str() else { continue };
        if let Some(id) = parse_id(name, "", ".pending") {
            pending.push(id);
        } else if let Some(id) = parse_id(name, "", ".owned") {
            match read_receipt(&key, &inbox, &entry.path(), id, false) {
                Ok(owned) => {
                    if let Some(intent) = owned.intent {
                        committed.insert(intent, id);
                    }
                    deadlines.push(owned.deadline);
                }
                // A busy receipt may already settle an intent. Defer recovery
                // until a complete index can be read, without another scan.
                Err(e) if e.is::<std::io::Error>() && !missing(&e) => complete = false,
                Err(_) => {}
            }
        }
    }
    if !complete || entries.next().is_some() {
        return Ok(deadlines);
    }
    // Finish only after enumeration so a newly created receipt cannot be
    // returned twice. An existing receipt, even if unreadable, is never replaced.
    for id in pending {
        let existing = committed.get(&id).copied();
        if let Ok(deadline) = finish_pending(&root, &key, id, None, existing)
            && existing.is_none()
        {
            deadlines.push(deadline);
        }
    }
    Ok(deadlines)
}

impl Receipt {
    fn open_copy(&self, delete: bool) -> Result<(fs::File, fs::File, PathBuf)> {
        let visible = Path::new(&self.deadline.path);
        let dir = physical_directory(visible.parent().context("Invalid batch")?)?;
        let path = dir.join(visible.file_name().context("Invalid name")?);
        let (directory, actual, _, _) = object(&dir, true, delete)?;
        ensure!(actual == self.parent, "Clipboard directory changed");
        let (handle, actual, size, stamp) = object(&path, false, delete)?;
        ensure!(
            self.file == actual && size == self.len && stamp == self.changed,
            "Clipboard file changed"
        );
        Ok((directory, handle, path))
    }
}

/// Keeps verified files open only for the native clipboard write. Windows
/// denies writes and renames through these handles. Unix expiry takes the
/// corresponding exclusive lock.
#[frb(opaque)]
pub struct ClipboardLease {
    _handles: Vec<fs::File>,
}

pub fn clipboard_hold(root: String, receipts: HashMap<String, String>) -> Result<ClipboardLease> {
    hold(&root, &receipts, SystemTime::now())
}

fn hold(root: &str, receipts: &HashMap<String, String>, now: SystemTime) -> Result<ClipboardLease> {
    ensure!(
        (1..=64).contains(&receipts.len()),
        "Invalid clipboard batch size"
    );
    let root = cache(root, false)?;
    let key = read_key(&root)?;
    let inbox = directory(&root, "inbox", false)?;
    let now = now.duration_since(UNIX_EPOCH)?.as_millis();
    let mut handles = Vec::with_capacity(receipts.len() + 1);
    let mut parent = None;
    for (value, path) in receipts {
        let id = parse_id(value, "", "").context("Invalid clipboard receipt")?;
        let marker = root.join(format!("{value}.owned"));
        let owned = read_receipt(&key, &inbox, &marker, id, false)?;
        ensure!(owned.deadline.path == *path, "Wrong clipboard path");
        ensure!(
            now < u128::from(owned.deadline.expires_at_ms),
            "Clipboard file expired"
        );
        let (directory, file, _) = owned.open_copy(false)?;
        if let Some(expected) = &parent {
            ensure!(expected == &owned.parent, "Mixed clipboard batches");
        } else {
            parent = Some(owned.parent);
            handles.push(directory);
        }
        #[cfg(unix)]
        unix::try_lock(&file, libc::LOCK_SH)?;
        handles.push(file);
    }
    Ok(ClipboardLease { _handles: handles })
}

pub fn clipboard_expire(
    root: String,
    ids: Vec<String>,
    protected_paths: Vec<String>,
) -> Result<Vec<String>> {
    expire(
        &cache(&root, false)?,
        &ids,
        &protected_paths,
        SystemTime::now(),
    )
}

fn expire(
    root: &Path,
    ids: &[String],
    protected: &[String],
    now: SystemTime,
) -> Result<Vec<String>> {
    let now = now.duration_since(UNIX_EPOCH)?.as_millis().try_into()?;
    let key = read_key(root)?;
    let inbox = directory(root, "inbox", false)?;
    let mut expired = Vec::new();
    for value in ids.iter().take(MAX_SCAN) {
        let Some(id) = parse_id(value, "", "") else {
            continue;
        };
        let path = root.join(format!("{value}.owned"));
        // An unreadable, damaged or busy entry cannot authorize a deletion.
        if let Ok(owned) = read_receipt(&key, &inbox, &path, id, true)
            && retire(&key, &path, owned, protected, now).is_ok()
        {
            expired.push(value.clone());
        }
    }
    Ok(expired)
}

fn retire(
    key: &[u8; 32],
    receipt: &Path,
    owned: Receipt,
    protected: &[String],
    now: u64,
) -> Result<()> {
    ensure!(now >= owned.deadline.expires_at_ms, "Not due");
    let visible = Path::new(&owned.deadline.path);
    let visible_dir = visible.parent().context("Invalid batch")?;
    ensure!(
        !protected
            .iter()
            .any(|p| Path::new(p) == visible || Path::new(p) == visible_dir),
        "In use"
    );
    let result = (|| -> Result<()> {
        let (directory, handle, path) = owned.open_copy(true)?;
        let dir = path.parent().context("Invalid batch")?;
        #[cfg(all(windows, not(test)))]
        let _guard = windows_clipboard::protect(&path)?;
        remove(&handle, &path, false)?;
        drop(handle);
        #[cfg(all(windows, not(test)))]
        drop(_guard);
        // Never recurse. A nonempty batch or a busy directory stays in place.
        if remove(&directory, dir, true).is_ok() {
            let reserved = dir.with_extension("batch");
            if let Ok((marker, bytes)) = read_marker(&reserved, true)
                && verify_reservation(key, &bytes, batch(leaf(dir)?)?, &owned.parent).is_ok()
            {
                let _ = remove(&marker, &reserved, false);
            }
        }
        Ok(())
    })();
    if let Err(e) = result
        && !missing(&e)
    {
        return Err(e);
    }
    ensure!(
        fs::symlink_metadata(visible).is_err_and(|e| e.kind() == ErrorKind::NotFound),
        "File remains"
    );
    remove(&owned.marker, receipt, false)?;
    Ok(())
}

#[cfg(all(windows, not(test)))]
mod windows_clipboard {
    use super::*;
    use windows_sys::Win32::{
        System::DataExchange::{
            CloseClipboard, GetClipboardData, IsClipboardFormatAvailable, OpenClipboard,
        },
        UI::Shell::DragQueryFileW,
    };

    pub(super) struct Guard;
    impl Drop for Guard {
        fn drop(&mut self) {
            // SAFETY: the guard exists only after a successful OpenClipboard on this thread.
            unsafe {
                CloseClipboard();
            }
        }
    }

    /// Hold the clipboard only across the final unlink. A busy clipboard or
    /// an unreadable file list defers expiry without changing clipboard data.
    pub(super) fn protect(path: &Path) -> Result<Guard> {
        const CF_HDROP: u32 = 15;
        let expected = display(path)?.to_lowercase();
        // SAFETY: the clipboard stays open while the borrowed HDROP is in use.
        // DragQueryFileW writes at most the capacity of the owned UTF-16 buffer.
        unsafe {
            ensure!(OpenClipboard(std::ptr::null_mut()) != 0, "Clipboard busy");
            let guard = Guard;
            if IsClipboardFormatAvailable(CF_HDROP) != 0 {
                let drop = GetClipboardData(CF_HDROP);
                ensure!(!drop.is_null(), "Clipboard not readable");
                let n = DragQueryFileW(drop, u32::MAX, std::ptr::null_mut(), 0);
                ensure!((1..=4096).contains(&n), "Unknown clipboard selection");
                for i in 0..n {
                    let len = DragQueryFileW(drop, i, std::ptr::null_mut(), 0);
                    ensure!((1..32768).contains(&len), "Invalid clipboard item");
                    let mut buf = vec![0u16; len as usize + 1];
                    ensure!(
                        DragQueryFileW(drop, i, buf.as_mut_ptr(), len + 1) == len,
                        "Truncated path"
                    );
                    let name = String::from_utf16(&buf[..len as usize])?.replace('/', "\\");
                    let plain = name.strip_prefix(r"\\?\").unwrap_or(&name);
                    ensure!(
                        plain.to_lowercase() != expected && !plain.contains('~'),
                        "File still referenced"
                    );
                }
            }
            Ok(guard)
        }
    }
}

#[cfg(unix)]
mod unix {
    use super::*;
    use std::fs::File;
    use std::os::fd::AsRawFd;
    use std::os::unix::fs::MetadataExt;

    // Rust 1.97's File::try_lock returns Unsupported on Android. Keep the
    // same nonblocking advisory lock for publication and expiry on Unix.
    pub(super) fn try_lock(file: &File, mode: libc::c_int) -> std::io::Result<()> {
        // SAFETY: the borrowed File owns the descriptor for the entire call.
        if unsafe { libc::flock(file.as_raw_fd(), mode | libc::LOCK_NB) } == 0 {
            Ok(())
        } else {
            Err(std::io::Error::last_os_error())
        }
    }

    pub(super) fn physical_directory(path: &Path) -> Result<PathBuf> {
        ensure!(
            fs::symlink_metadata(path)?.is_dir() && fs::canonicalize(path)? == path,
            "Aliased directory"
        );
        Ok(path.to_owned())
    }

    fn identity(meta: &fs::Metadata, dir: bool) -> Result<Identity> {
        ensure!(
            if dir {
                meta.is_dir()
            } else {
                meta.is_file() && meta.nlink() == 1
            },
            "Unexpected clipboard object"
        );
        ensure!(meta.ino() != 0, "Unknown file identity");
        Ok(Identity {
            volume: meta.dev(),
            id: u128::from(meta.ino()).to_le_bytes(),
            created: 0,
        })
    }

    pub(super) fn object(
        path: &Path,
        dir: bool,
        delete: bool,
    ) -> Result<(File, Identity, u64, i64)> {
        let expected = identity(&fs::symlink_metadata(path)?, dir)?;
        ensure!(fs::canonicalize(path)? == path, "Aliased clipboard object");
        let file = File::open(path)?;
        if delete && !dir {
            try_lock(&file, libc::LOCK_EX)?;
        }
        let meta = file.metadata()?;
        ensure!(
            identity(&meta, dir)? == expected,
            "Clipboard object changed"
        );
        Ok((
            file,
            expected,
            meta.size(),
            meta.ctime() * 1_000_000_000 + meta.ctime_nsec(),
        ))
    }

    pub(super) fn remove(file: &File, path: &Path, dir: bool) -> Result<()> {
        // Only app-private directories are admitted. Recheck the directory
        // entry against the held descriptor immediately before unlink.
        ensure!(
            identity(&file.metadata()?, dir)? == identity(&fs::symlink_metadata(path)?, dir)?,
            "Clipboard object replaced"
        );
        if dir {
            fs::remove_dir(path)?;
        } else {
            fs::remove_file(path)?;
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn fixture() -> Result<(PathBuf, String, String, PathBuf, PathBuf)> {
        let parent = fs::canonicalize(std::env::temp_dir())?.join(Uuid::new_v4().to_string());
        fs::create_dir(&parent)?;
        let root = display(&parent.join(ROOT))?;
        let batch = Uuid::new_v4().to_string();
        let dir = PathBuf::from(reserve(&root, &batch, &OnceLock::new())?);
        let stage = dir.join(format!("{STAGE_PREFIX}{}", Uuid::new_v4()));
        fs::create_dir(&stage)?;
        Ok((parent, root, batch, dir, stage))
    }

    fn cleanup(parent: PathBuf) -> Result<()> {
        // The fixture is a fresh, private directory under the physical temp root.
        ensure!(
            parent.parent() == Some(fs::canonicalize(std::env::temp_dir())?.as_path())
                && fs::canonicalize(&parent)? == parent,
            "Fixture moved"
        );
        fs::remove_dir_all(parent)?;
        Ok(())
    }

    #[test]
    fn startup_reaps_only_empty_reservations_after_all_publishers_exit() -> Result<()> {
        let parent = fs::canonicalize(std::env::temp_dir())?.join(Uuid::new_v4().to_string());
        fs::create_dir(&parent)?;
        let root = parent.join(ROOT);
        let path = display(&root)?;
        let inbox = root.join("inbox");
        let one = OnceLock::new();
        let two = OnceLock::new();
        let request = |owner| reserve(&path, &Uuid::new_v4().to_string(), owner).map(PathBuf::from);
        let empty = request(&one)?;
        let occupied = request(&one)?;
        let replaced = request(&two)?;
        let damaged = request(&two)?;
        let legacy = request(&two)?;
        assert_eq!(one.get().unwrap().identity, two.get().unwrap().identity);
        fs::write(occupied.join("extra"), b"keep")?;
        fs::rename(&replaced, parent.join("original"))?;
        fs::create_dir(&replaced)?;
        fs::write(damaged.with_extension("batch"), b"damaged")?;
        let id = batch(leaf(&legacy)?)?;
        let (_, directory_id, _, _) = object(&physical_directory(&legacy)?, true, false)?;
        fs::write(
            legacy.with_extension("batch"),
            reservation(&read_key(&root)?, id, &directory_id, None),
        )?;

        let scan = || clipboard_deadlines(path.clone());
        assert!(scan()?.is_empty());
        assert!(empty.is_dir());
        // A replaced lock admits a new exclusive reader, never a right to
        // remove a directory published under the old identity.
        let lock = inbox.join(RESERVATION_LEASE);
        let original = parent.join("original.lock");
        fs::rename(&lock, &original)?;
        fs::write(&lock, [])?;
        assert!(scan()?.is_empty());
        assert!(empty.is_dir());
        fs::remove_file(&lock)?;
        fs::rename(&original, &lock)?;
        drop(one);
        assert!(scan()?.is_empty());
        assert!(empty.with_extension("batch").exists());
        drop(two);
        assert!(scan()?.is_empty());
        assert!(!empty.exists());
        assert!(!empty.with_extension("batch").exists());
        assert_eq!(fs::read(occupied.join("extra"))?, b"keep");
        fs::remove_file(occupied.join("extra"))?;
        for dir in [occupied, replaced, damaged, legacy] {
            fs::remove_file(dir.with_extension("batch"))?;
            fs::remove_dir(dir)?;
        }
        fs::remove_dir(parent.join("original"))?;
        fs::remove_file(inbox.join(RESERVATION_LEASE))?;
        fs::remove_dir(inbox)?;
        fs::remove_file(root.join("key-v1"))?;
        fs::remove_dir(root)?;
        fs::remove_dir(parent)?;
        Ok(())
    }

    #[test]
    fn recovers_only_after_the_verified_file_moved_and_keeps_the_original_deadline() -> Result<()> {
        let (parent, root, _, dir, stage) = fixture()?;
        let index = cache(&root, false)?;
        let source = stage.join("notes.txt");
        let target = dir.join("notes.txt");
        fs::write(&source, b"verified")?;
        let proof = clipboard_stage_proof(display(&source)?)?;
        let intent = Uuid::from_slice(&proof)?.simple().to_string();
        let pending = index.join(format!("{intent}.pending"));
        let bytes = fs::read(&pending)?;
        let started = u64::from_le_bytes(bytes[40..48].try_into()?);
        assert!(clipboard_deadlines(root.clone())?.is_empty());
        assert_eq!(fs::read(&source)?, b"verified");

        fs::rename(&source, &target)?;
        fs::remove_dir(stage)?;
        // Restart after rename, before the publisher could call clipboard_record.
        let leases = clipboard_deadlines(root.clone())?;
        assert_eq!(leases.len(), 1);
        assert_eq!(leases[0].path, display(&target)?);
        let due = UNIX_EPOCH + Duration::from_millis(started) + LIFETIME;
        assert_eq!(
            UNIX_EPOCH + Duration::from_millis(leases[0].expires_at_ms),
            due
        );
        assert!(!pending.exists());

        // A torn final record cannot block a new commit or be overwritten.
        let torn = index.join(format!("{}.owned", leases[0].id));
        fs::write(&torn, COMMITTED)?;
        fs::write(&pending, &bytes)?;
        let recovered = clipboard_deadlines(root.clone())?;
        assert_eq!(recovered.len(), 1);
        assert_ne!(recovered[0].id, leases[0].id);
        assert_eq!(recovered[0].expires_at_ms, leases[0].expires_at_ms);
        assert_eq!(fs::read(&torn)?, COMMITTED);
        assert!(!pending.exists());

        // Simulate termination between committing the final receipt and cleanup.
        fs::write(&pending, bytes)?;
        let restored = clipboard_deadlines(root.clone())?;
        assert_eq!(restored.len(), 1);
        assert_eq!(restored[0].id, recovered[0].id);
        assert!(!pending.exists());
        let ids = vec![recovered[0].id.clone()];
        assert!(expire(&index, &ids, &[], due - Duration::from_millis(1))?.is_empty());
        assert_eq!(expire(&index, &ids, &[], due)?, ids);
        assert!(!target.exists());
        assert!(!dir.with_extension("batch").exists());
        assert!(clipboard_deadlines(root)?.is_empty());
        cleanup(parent)
    }

    #[test]
    fn pending_receipts_do_not_adopt_conflicts_edits_or_replaced_directories() -> Result<()> {
        let (parent, root, batch, dir, stage) = fixture()?;
        let index = cache(&root, false)?;
        let prepare = |name: &str| -> Result<Vec<u8>> {
            let source = stage.join(name);
            fs::write(&source, b"original")?;
            clipboard_stage_proof(display(&source)?)
        };
        let conflict = dir.join("old.txt");
        fs::write(&conflict, b"original")?;
        let proof = prepare("old.txt")?;
        let numbered = dir.join("old (2).txt");
        fs::rename(stage.join("old.txt"), &numbered)?;
        assert!(record(&root, &batch, &conflict, &proof, SystemTime::now()).is_err());

        let edited = dir.join("edited.txt");
        prepare("edited.txt")?;
        fs::rename(stage.join("edited.txt"), &edited)?;
        let modified = fs::metadata(&edited)?.modified()?;
        fs::write(&edited, b"new data")?;
        fs::File::options()
            .write(true)
            .open(&edited)?
            .set_modified(modified)?;

        let proof_damaged = prepare("damaged.txt")?;
        let pending = index.join(format!(
            "{}.pending",
            Uuid::from_slice(&proof_damaged)?.simple()
        ));
        let mut bytes = fs::read(&pending)?;
        bytes[40] ^= 1;
        fs::write(pending, bytes)?;
        fs::rename(stage.join("damaged.txt"), dir.join("damaged.txt"))?;
        assert!(clipboard_deadlines(root.clone())?.is_empty());
        // Only the live publisher can attest the alternate collision-safe name.
        let lease = record(&root, &batch, &numbered, &proof, SystemTime::now())?;
        assert_eq!(lease.path, display(&numbered)?);
        let ids = vec![lease.id];
        assert_eq!(
            expire(&index, &ids, &[], SystemTime::now() + LIFETIME)?,
            ids
        );
        assert_eq!(fs::read(&conflict)?, b"original");
        assert_eq!(fs::read(&edited)?, b"new data");
        assert_eq!(fs::read(dir.join("damaged.txt"))?, b"original");

        let old = parent.join("moved");
        prepare("moved.txt")?;
        fs::rename(&dir, &old)?;
        fs::create_dir(&dir)?;
        fs::rename(
            old.join(leaf(&stage)?).join("moved.txt"),
            dir.join("moved.txt"),
        )?;
        fs::create_dir(&stage)?;
        assert!(prepare("unreserved.txt").is_err());
        assert!(clipboard_deadlines(root)?.is_empty());
        assert_eq!(fs::read(dir.join("moved.txt"))?, b"original");
        cleanup(parent)
    }

    #[test]
    fn expires_only_unchanged_inactive_publications_after_a_day() -> Result<()> {
        let (parent, root, batch, dir, stage) = fixture()?;
        let start = UNIX_EPOCH + Duration::from_secs(1_800_000_000);
        let due = start + LIFETIME;
        let mut ids = Vec::new();
        let names = [
            "first.txt",
            "second.txt",
            "replaced.txt",
            "edited.txt",
            "linked.txt",
            "tampered.txt",
        ];
        for name in names {
            let source = stage.join(name);
            fs::write(&source, b"original")?;
            let proof = clipboard_stage_proof(display(&source)?)?;
            let to = dir.join(name);
            fs::rename(&source, &to)?;
            let entry = record(&root, &batch, &to, &proof, start)?;
            assert_eq!(
                u128::from(entry.expires_at_ms),
                due.duration_since(UNIX_EPOCH)?.as_millis()
            );
            ids.push(entry.id);
        }
        fs::remove_dir(&stage)?;
        let root_dir = cache(&root, false)?;
        // Receipts created before pre-registration must keep their original lifetime.
        let legacy = root_dir.join(format!("{}.owned", ids[0]));
        let key = read_key(&root_dir)?;
        let mut bytes = unseal(&key, &fs::read(&legacy)?)?.to_vec();
        bytes[..8].copy_from_slice(MAGIC);
        bytes.drain(24..40);
        fs::write(legacy, seal(&key, bytes))?;
        assert_eq!(clipboard_deadlines(root.clone())?.len(), names.len());
        let original = dir.join(names[0]);
        let receipt = |i: usize| (ids[i].clone(), display(&dir.join(names[i])).unwrap());
        let batch = HashMap::from([receipt(0), receipt(2)]);
        drop(hold(&root, &batch, start)?);
        assert!(hold(&root, &batch, due).is_err());
        let held = hold(&root, &HashMap::from([receipt(0)]), start)?;
        fs::rename(dir.join(names[2]), parent.join("moved"))?;
        assert!(hold(&root, &batch, start).is_err());
        fs::write(dir.join(names[2]), b"new data")?;
        assert!(hold(&root, &batch, start).is_err());
        fs::write(dir.join(names[3]), b"edited")?;
        fs::hard_link(dir.join(names[4]), parent.join("copy"))?;
        let receipt = root_dir.join(format!("{}.owned", ids[5]));
        let mut content = fs::read(&receipt)?;
        content[40] ^= 1;
        fs::write(receipt, content)?;
        fs::write(dir.join("untracked.txt"), b"untracked")?;
        assert!(expire(&root_dir, &ids, &[], due - Duration::from_millis(1))?.is_empty());
        assert!(expire(&root_dir, &ids, &[display(&dir.join(names[1]))?], due)?.is_empty());
        drop(held);
        assert_eq!(expire(&root_dir, &ids, &[], due)?, ids[..2]);
        assert!(expire(&root_dir, &ids, &[], due)?.is_empty());
        assert!(!original.exists());
        assert!(!dir.join(names[1]).exists());
        assert_eq!(fs::read(dir.join(names[2]))?, b"new data");
        assert_eq!(fs::read(dir.join(names[3]))?, b"edited");
        for name in &names[4..] {
            assert_eq!(fs::read(dir.join(name))?, b"original");
        }
        assert_eq!(fs::read(dir.join("untracked.txt"))?, b"untracked");
        assert_eq!(fs::read(parent.join("moved"))?, b"original");
        assert!(clipboard_reserve(root, "../untrusted".into()).is_err());
        cleanup(parent)
    }
}
