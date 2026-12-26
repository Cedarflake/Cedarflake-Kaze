use localsend::model::transfer::FileMetadata;
use std::fs::{File, Metadata};
use std::path::PathBuf;

/// Reads the timestamps of the file at `path` in the protocol's RFC 3339
/// format with nanosecond precision, which Dart's `DateTime` cannot express.
/// `None` when the file cannot be inspected or provides no timestamps.
pub async fn read_file_metadata(path: String) -> Option<FileMetadata> {
    FileMetadata::from_path(std::path::Path::new(&path))
}

/// Local selection data. Only timestamps and length belong in the transfer offer.
pub struct RsClipboardMetadata {
    pub size: u64,
    pub modified: Option<String>,
    pub accessed: Option<String>,
    pub identity: Option<String>,
}

pub async fn read_clipboard_metadata(path: String) -> Option<RsClipboardMetadata> {
    let (_, metadata, identity) = open_clipboard_file(path.into()).await?;
    let times = FileMetadata::from_fs_metadata(&metadata);
    Some(RsClipboardMetadata {
        size: metadata.len(),
        modified: times.as_ref().and_then(|value| value.modified.clone()),
        accessed: times.and_then(|value| value.accessed),
        identity,
    })
}

pub(super) async fn open_clipboard_file(path: PathBuf) -> Option<(File, Metadata, Option<String>)> {
    tokio::task::spawn_blocking(move || {
        let mut options = File::options();
        options.read(true);
        #[cfg(unix)]
        {
            use std::os::unix::fs::OpenOptionsExt;
            // A queued path may have become a FIFO. Do not wait for a writer.
            options.custom_flags(libc::O_NONBLOCK);
        }
        let file = options.open(path).ok()?;
        let metadata = file.metadata().ok()?;
        if !metadata.is_file() {
            return None;
        }
        let identity = source_identity(&file, &metadata);
        Some((file, metadata, identity))
    })
    .await
    .ok()?
}

#[cfg(unix)]
fn source_identity(_: &File, meta: &Metadata) -> Option<String> {
    use std::os::unix::fs::MetadataExt;
    (meta.ino() != 0).then(|| format!("{}:{}", meta.dev(), meta.ino()))
}

#[cfg(windows)]
fn source_identity(file: &File, _: &Metadata) -> Option<String> {
    use std::os::windows::io::AsRawHandle;
    use windows_sys::Win32::Storage::FileSystem::{
        FILE_ID_INFO, FileIdInfo, GetFileInformationByHandleEx,
    };
    let mut info = FILE_ID_INFO::default();
    // SAFETY: File owns the live handle. FileIdInfo takes this exact output type and size.
    let ok = unsafe {
        GetFileInformationByHandleEx(
            file.as_raw_handle(),
            FileIdInfo,
            (&raw mut info).cast(),
            size_of::<FILE_ID_INFO>() as u32,
        )
    };
    let id = u128::from_le_bytes(info.FileId.Identifier);
    (ok != 0 && id != 0).then(|| format!("{}:{id}", info.VolumeSerialNumber))
}

#[cfg(not(any(unix, windows)))]
fn source_identity(_: &File, _: &Metadata) -> Option<String> {
    None
}
