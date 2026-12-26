//! Local retention receipts for verified clipboard publications. Peer metadata
//! can request delivery but supplies neither a deletion path nor a deadline.
use super::{
    Identity, MAX_SCAN, Reader, STAGE_PREFIX, create_record, missing, parse_id, put_id, put_str,
    read_key, safe_filename, seal, unseal,
};
use anyhow::{Context, Result, ensure};
use std::{
    fs,
    io::{ErrorKind, Read},
    path::{Path, PathBuf},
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
const MAX_RECEIPT: u64 = 2048;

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
    batch(&batch_id)?;
    let root = cache(&root, true)?;
    read_key(&root)?;
    let dir = directory(&root, "inbox", true)?.join(batch_id);
    fs::create_dir(&dir)?;
    display(&physical_directory(&dir)?)
}

fn proof(file: &Identity, size: u64) -> Vec<u8> {
    let mut bytes = Vec::new();
    put_id(&mut bytes, file);
    bytes.extend_from_slice(&size.to_le_bytes());
    bytes
}

/// Capture the private stage before publication. A replacement at the
/// destination must never be enrolled as the file Kaze produced.
pub fn clipboard_stage_proof(path: String) -> Result<Vec<u8>> {
    let path = Path::new(&path);
    let dir = physical_directory(path.parent().context("Missing stage directory")?)?;
    ensure!(
        dir.file_name()
            .and_then(|n| n.to_str())
            .is_some_and(|s| s.starts_with(STAGE_PREFIX)),
        "Not a receive stage"
    );
    let (_, id, size, _) = object(
        &dir.join(path.file_name().context("Missing stage")?),
        false,
        false,
    )?;
    Ok(proof(&id, size))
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
    let id = batch(batch_id)?;
    let name = path
        .file_name()
        .and_then(|s| s.to_str())
        .context("Missing clipboard name")?;
    ensure!(safe_filename(name), "Invalid clipboard name");
    let dir = directory(&root, "inbox", false)?.join(batch_id);
    ensure!(
        physical_directory(path.parent().context("Missing batch")?)? == dir,
        "Wrong batch"
    );
    let (_dir, parent, _, _) = object(&dir, true, false)?;
    let (_handle, file, size, changed) = object(&dir.join(name), false, false)?;
    ensure!(
        proof(&file, size) == stage,
        "Clipboard publication identity changed"
    );
    let entry = Uuid::new_v4();
    let mut bytes = MAGIC.to_vec();
    bytes.extend_from_slice(entry.as_bytes());
    bytes.extend_from_slice(id.as_bytes());
    let received = u64::try_from(completed.duration_since(UNIX_EPOCH)?.as_millis())?;
    bytes.extend_from_slice(&received.to_le_bytes());
    put_id(&mut bytes, &parent);
    put_id(&mut bytes, &file);
    bytes.extend_from_slice(&size.to_le_bytes());
    bytes.extend_from_slice(&changed.to_le_bytes());
    put_str(&mut bytes, name)?;
    create_record(
        &root.join(format!("{}.owned", entry.simple())),
        &seal(&read_key(&root)?, bytes),
    )?;
    ClipboardDeadline::new(entry, received, path)
}

struct Receipt {
    marker: fs::File,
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
    let (marker, _, len, _) = object(receipt, false, delete)?;
    ensure!(len <= MAX_RECEIPT, "Oversized receipt");
    let mut bytes = Vec::new();
    (&marker).take(MAX_RECEIPT + 1).read_to_end(&mut bytes)?;
    let mut reader = Reader(unseal(key, &bytes)?);
    ensure!(
        reader.take(8)? == MAGIC && reader.take(16)? == id.as_bytes(),
        "Wrong receipt"
    );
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
        deadline: ClipboardDeadline::new(id, received, &path)?,
        parent,
        file,
        len,
        changed,
    })
}

/// Read only the local receipt index on startup. Timers target specific
/// entries thereafter, without enumerating the cache or user folders.
pub fn clipboard_deadlines(root: String) -> Result<Vec<ClipboardDeadline>> {
    let root = match cache(&root, false) {
        Ok(root) => root,
        Err(e) if missing(&e) => return Ok(Vec::new()),
        Err(e) => return Err(e),
    };
    let key = read_key(&root)?;
    let inbox = directory(&root, "inbox", false)?;
    let mut deadlines = Vec::new();
    for entry in fs::read_dir(&root)?.take(MAX_SCAN).flatten() {
        let Some(id) = entry
            .file_name()
            .to_str()
            .and_then(|s| parse_id(s, "", ".owned"))
        else {
            continue;
        };
        if let Ok(owned) = read_receipt(&key, &inbox, &entry.path(), id, false) {
            deadlines.push(owned.deadline);
        }
    }
    Ok(deadlines)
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
            && retire(&path, owned, protected, now).is_ok()
        {
            expired.push(value.clone());
        }
    }
    Ok(expired)
}

fn retire(receipt: &Path, owned: Receipt, protected: &[String], now: u64) -> Result<()> {
    let Receipt {
        marker,
        deadline,
        parent,
        file,
        len,
        changed,
    } = owned;
    ensure!(now >= deadline.expires_at_ms, "Not due");
    let visible = Path::new(&deadline.path);
    let visible_dir = visible.parent().context("Invalid batch")?;
    ensure!(
        !protected
            .iter()
            .any(|p| Path::new(p) == visible || Path::new(p) == visible_dir),
        "In use"
    );
    let result = (|| -> Result<()> {
        let dir = physical_directory(visible_dir)?;
        let path = dir.join(visible.file_name().context("Invalid name")?);
        let (directory, actual, _, _) = object(&dir, true, true)?;
        ensure!(actual == parent, "Clipboard directory changed");
        let (handle, actual, size, stamp) = object(&path, false, true)?;
        ensure!(
            file == actual && size == len && stamp == changed,
            "Clipboard file changed"
        );
        #[cfg(all(windows, not(test)))]
        let _guard = windows_clipboard::protect(&path)?;
        remove(&handle, &path, false)?;
        drop(handle);
        // Never recurse. A nonempty batch or a busy directory stays in place.
        let _ = remove(&directory, &dir, true);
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
    remove(&marker, receipt, false)?;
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
    use std::os::unix::fs::MetadataExt;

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
            file.try_lock()?;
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

    #[test]
    fn expires_only_unchanged_inactive_publications_after_a_day() -> Result<()> {
        let parent = fs::canonicalize(std::env::temp_dir())?.join(Uuid::new_v4().to_string());
        fs::create_dir(&parent)?;
        let root = display(&parent.join(ROOT))?;
        let batch = Uuid::new_v4().to_string();
        let dir = PathBuf::from(clipboard_reserve(root.clone(), batch.clone())?);
        let stage = dir.join(format!("{STAGE_PREFIX}{}", Uuid::new_v4()));
        fs::create_dir(&stage)?;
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
        assert_eq!(clipboard_deadlines(root.clone())?.len(), names.len());
        let root_dir = cache(&root, false)?;
        let original = dir.join(names[0]);
        let held = fs::File::open(&original)?;
        #[cfg(unix)]
        held.try_lock_shared()?;
        fs::rename(dir.join(names[2]), parent.join("moved"))?;
        fs::write(dir.join(names[2]), b"new data")?;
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
        // The fixture is a fresh, private directory under the physical temp root.
        ensure!(
            parent.parent() == Some(fs::canonicalize(std::env::temp_dir())?.as_path())
                && fs::canonicalize(&parent)? == parent,
            "Fixture moved"
        );
        fs::remove_dir_all(parent)?;
        Ok(())
    }
}
