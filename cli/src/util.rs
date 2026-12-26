use crossterm::terminal::{Clear, ClearType};
use crossterm::{cursor, execute};
use localsend::util::filename;
use std::path::{Path, PathBuf};
use std::time::{Duration, Instant};

/// Enters the alternate screen for a modal widget (the file picker or the
/// device list). The caller must suspend the log UI first and resume it
/// after [leave_alternate_screen].
pub fn enter_alternate_screen() -> anyhow::Result<()> {
    execute!(
        std::io::stdout(),
        crossterm::terminal::EnterAlternateScreen,
        cursor::Hide
    )?;
    Ok(())
}

/// Leaves the alternate screen. Must be called exactly once per enter.
///
/// Clears via crossterm, not `Terminal::clear`: the latter queries the
/// cursor position, whose response is read from the event stream but
/// the keyboard reader thread is parked in `crossterm::event::read()`,
/// so the query only ever returns after crossterm's 2s timeout.
pub fn leave_alternate_screen() {
    let _ = execute!(
        std::io::stdout(),
        Clear(ClearType::All),
        cursor::MoveTo(0, 0),
        crossterm::terminal::LeaveAlternateScreen,
        cursor::Show
    );
}

/// Clears the alternate screen without leaving it, for handing it over from
/// one modal to the next — leaving and re-entering would flash the main
/// screen in between.
pub fn clear_alternate_screen() {
    let _ = execute!(
        std::io::stdout(),
        Clear(ClearType::All),
        cursor::MoveTo(0, 0)
    );
}

pub fn format_bytes(bytes: u64) -> String {
    const UNITS: [&str; 5] = ["B", "KB", "MB", "GB", "TB"];
    let mut value = bytes as f64;
    let mut unit = 0;
    while value >= 1000.0 && unit < UNITS.len() - 1 {
        value /= 1000.0;
        unit += 1;
    }
    match unit {
        0 => format!("{bytes} B"),
        _ => format!("{value:.1} {}", UNITS[unit]),
    }
}

pub fn format_speed(bytes_per_sec: f64) -> String {
    format!("{}/s", format_bytes(bytes_per_sec.max(0.0) as u64))
}

pub fn format_duration(duration: Duration) -> String {
    let secs = duration.as_secs();
    let (h, m, s) = (secs / 3600, (secs % 3600) / 60, secs % 60);
    if h > 0 {
        format!("{h}h {m}m")
    } else if m > 0 {
        format!("{m}m {s}s")
    } else {
        format!("{s}s")
    }
}

/// The width of the terminal in columns, falling back to 120 when it cannot be
/// determined (e.g. when the output is not a terminal).
pub fn terminal_width() -> usize {
    crossterm::terminal::size()
        .map(|(w, _)| w as usize)
        .unwrap_or(120)
}

pub fn progress_bar(fraction: f64, width: usize) -> String {
    let filled = (fraction.clamp(0.0, 1.0) * width as f64).round() as usize;
    format!("{}{}", "#".repeat(filled), "-".repeat(width - filled))
}

/// Windows reports opening an existing directory with create_new as
/// PermissionDenied. Treat that as a name collision only if non-following
/// metadata proves the exact entry is already occupied. Do not swallow
/// permission failures when the candidate is missing or cannot be inspected.
fn is_name_collision(path: &Path, error: &std::io::Error) -> bool {
    match error.kind() {
        std::io::ErrorKind::AlreadyExists => true,
        std::io::ErrorKind::PermissionDenied => std::fs::symlink_metadata(path).is_ok(),
        _ => false,
    }
}

/// Creates an empty file in `dir` for `file_name`, appending ` (1)`, ` (2)`, …
/// before the extension on collisions, and returns its path.
///
/// Creating the file reserves the name, so that uploads running at the same
/// time never share a path.
///
/// `file_name` comes from the sender and is untrusted: it is collapsed to its
/// final path component and sanitized for the local filesystem, so it can
/// neither escape the target directory nor carry illegal characters.
pub fn create_unique(dir: &Path, file_name: &str) -> std::io::Result<ReservedFile> {
    let name = filename::sanitize_path(file_name, filename::Rules::current());
    let (stem, extension) = match name.rsplit_once('.') {
        Some((stem, extension)) if !stem.is_empty() => (stem, format!(".{extension}")),
        _ => (name.as_str(), String::new()),
    };

    let mut options = std::fs::OpenOptions::new();
    options.write(true).create_new(true);
    #[cfg(windows)]
    {
        use std::os::windows::fs::OpenOptionsExt;
        use windows_sys::Win32::Foundation::GENERIC_WRITE;
        use windows_sys::Win32::Storage::FileSystem::{DELETE, FILE_SHARE_READ};
        // Only the two handles to this reservation may write, rename or remove it.
        options
            .access_mode(GENERIC_WRITE | DELETE)
            .share_mode(FILE_SHARE_READ);
    }
    let mut path = dir.join(&name);
    let mut i = 0;
    loop {
        match options.open(&path) {
            Err(err) if is_name_collision(&path, &err) => {
                i += 1;
                path = dir.join(format!("{stem} ({i}){extension}"));
            }
            result => return result.map(|file| ReservedFile { file, path }),
        }
    }
}

#[derive(Debug)]
pub struct ReservedFile {
    file: std::fs::File,
    pub path: PathBuf,
}

impl ReservedFile {
    pub fn writer(&self) -> std::io::Result<std::fs::File> {
        self.file.try_clone()
    }

    #[cfg(windows)]
    pub fn discard(self) -> std::io::Result<()> {
        use std::os::windows::io::AsRawHandle;
        use windows_sys::Win32::Storage::FileSystem::{
            FILE_DISPOSITION_INFO, FileDispositionInfo, SetFileInformationByHandle,
        };
        let info = FILE_DISPOSITION_INFO { DeleteFile: true };
        // SAFETY: the exclusive, DELETE-capable file remains live throughout
        // the call. Its original handle, never the name, selects the object.
        let ok = unsafe {
            SetFileInformationByHandle(
                self.file.as_raw_handle(),
                FileDispositionInfo,
                (&info as *const FILE_DISPOSITION_INFO).cast(),
                std::mem::size_of_val(&info) as u32,
            )
        };
        if ok == 0 {
            return Err(std::io::Error::last_os_error());
        }
        Ok(())
    }

    #[cfg(unix)]
    pub fn discard(self) -> std::io::Result<()> {
        use std::os::unix::fs::MetadataExt;
        let owned = self.file.metadata()?;
        let actual = std::fs::symlink_metadata(&self.path)?;
        if !actual.is_file()
            || actual.nlink() != 1
            || (owned.dev(), owned.ino()) != (actual.dev(), actual.ino())
        {
            return Err(std::io::Error::other("Receive reservation changed"));
        }
        std::fs::remove_file(&self.path)
    }

    #[cfg(not(any(unix, windows)))]
    pub fn discard(self) -> std::io::Result<()> {
        Err(std::io::Error::other(
            "Cannot verify the receive reservation",
        ))
    }
}

/// Estimates the transfer speed from cumulative byte counts, smoothed with an
/// exponential moving average.
pub struct SpeedMeter {
    last_bytes: u64,
    last_time: Instant,
    ema: f64,
}

impl SpeedMeter {
    pub fn new() -> Self {
        Self {
            last_bytes: 0,
            last_time: Instant::now(),
            ema: 0.0,
        }
    }

    pub fn update(&mut self, bytes_now: u64) -> f64 {
        let now = Instant::now();
        let dt = now.duration_since(self.last_time).as_secs_f64();
        if dt < 0.1 {
            return self.ema;
        }
        let instantaneous = bytes_now.saturating_sub(self.last_bytes) as f64 / dt;
        self.ema = match self.ema {
            0.0 => instantaneous,
            ema => ema * 0.7 + instantaneous * 0.3,
        };
        self.last_bytes = bytes_now;
        self.last_time = now;
        self.ema
    }
}

#[cfg(test)]
mod tests {
    use super::{create_unique, is_name_collision};
    use std::path::PathBuf;

    fn temp_dir() -> PathBuf {
        let dir = std::env::temp_dir().join(format!("kaze-cli-{}", uuid::Uuid::new_v4()));
        std::fs::create_dir(&dir).unwrap();
        dir
    }

    #[test]
    fn a_created_name_is_taken() {
        let dir = temp_dir();

        for (name, expected) in [
            ("a.txt", "a.txt"),
            ("a.txt", "a (1).txt"),
            ("a.txt", "a (2).txt"),
            ("folder/a.txt", "a (3).txt"),
            ("a", "a"),
            ("a", "a (1)"),
            (".a", ".a"),
            (".a", ".a (1)"),
        ] {
            assert_eq!(create_unique(&dir, name).unwrap().path, dir.join(expected));
        }

        std::fs::remove_dir_all(dir).unwrap();
    }

    #[test]
    fn existing_files_and_directories_are_left_alone() {
        let dir = temp_dir();
        std::fs::write(dir.join("a.txt"), "content").unwrap();
        let occupied_directory = dir.join("a (1).txt");
        std::fs::create_dir(&occupied_directory).unwrap();
        let sentinel = occupied_directory.join("keep.txt");
        std::fs::write(&sentinel, "directory contents").unwrap();

        assert_eq!(
            create_unique(&dir, "a.txt").unwrap().path,
            dir.join("a (2).txt")
        );
        assert_eq!(std::fs::read(dir.join("a.txt")).unwrap(), b"content");
        assert!(
            std::fs::symlink_metadata(&occupied_directory)
                .unwrap()
                .is_dir()
        );
        assert_eq!(std::fs::read(&sentinel).unwrap(), b"directory contents");

        std::fs::remove_dir_all(dir).unwrap();
    }

    #[test]
    fn permission_denied_is_a_collision_only_for_a_proven_existing_entry() {
        let dir = temp_dir();
        let occupied = dir.join("occupied");
        std::fs::create_dir(&occupied).unwrap();
        let denied = std::io::Error::from(std::io::ErrorKind::PermissionDenied);
        assert!(is_name_collision(&occupied, &denied));
        assert!(!is_name_collision(&dir.join("missing"), &denied));
        let not_found = std::io::Error::from(std::io::ErrorKind::NotFound);
        assert!(!is_name_collision(&occupied, &not_found));
        std::fs::remove_dir_all(dir).unwrap();
    }

    #[cfg(unix)]
    #[test]
    fn a_dangling_symlink_is_occupied_without_following_it() {
        let dir = temp_dir();
        let link = dir.join("name.txt");
        let missing = dir.join("missing-target");
        std::os::unix::fs::symlink(&missing, &link).unwrap();
        let denied = std::io::Error::from(std::io::ErrorKind::PermissionDenied);
        assert!(is_name_collision(&link, &denied));
        assert_eq!(
            create_unique(&dir, "name.txt").unwrap().path,
            dir.join("name (1).txt")
        );
        assert!(
            std::fs::symlink_metadata(&link)
                .unwrap()
                .file_type()
                .is_symlink()
        );
        assert!(!missing.exists());
        std::fs::remove_dir_all(dir).unwrap();
    }

    #[test]
    fn a_missing_directory_is_an_error() {
        let dir = std::env::temp_dir().join(format!("kaze-cli-{}", uuid::Uuid::new_v4()));

        let err = create_unique(&dir, "a.txt").unwrap_err();

        assert_eq!(err.kind(), std::io::ErrorKind::NotFound);
    }
}
