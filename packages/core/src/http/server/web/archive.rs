use super::{request_content, WebDownloadState};
use crate::http::server::common::collect_to_json::CollectToJson;
use crate::http::server::common::error::AppError;
use crate::http::server::common::response::BoxedBody;
use crate::util::filename::{sanitize, Rules};
use bytes::Bytes;
use http_body_util::{BodyExt, StreamBody};
use hyper::body::{Frame, Incoming};
use hyper::{http, Response, StatusCode};
use std::collections::HashSet;
use std::io::{self, BufWriter, Write};
use std::sync::Arc;
use tokio::sync::mpsc;
use tokio_stream::{wrappers::ReceiverStream, StreamExt};
use zip::{write::SimpleFileOptions, CompressionMethod, ZipWriter};

/// The caller already verified the session and peer. Resolve every submitted ID
/// before opening any source, and never accept a path from the form.
pub(super) async fn download(
    body: Incoming,
    web: Arc<WebDownloadState>,
    session: String,
) -> Result<Response<BoxedBody>, AppError> {
    let form = body.collect_limited(4 * 1024 * 1024).await?;
    let mut ids = Vec::new();
    let mut seen = HashSet::new();
    for (key, value) in form_urlencoded::parse(&form) {
        if key != "fileId" || !web.files.contains_key(value.as_ref()) {
            return Err(AppError::Status(StatusCode::BAD_REQUEST));
        }
        if seen.insert(value.clone()) {
            ids.push(value.into_owned());
        }
    }
    if ids.is_empty() {
        return Err(AppError::BadRequest("Select files to download.".to_owned()));
    }
    let slot = web
        .archives
        .clone()
        .try_acquire_owned()
        .map_err(|_| AppError::Status(StatusCode::SERVICE_UNAVAILABLE))?;
    let (tx, rx) = mpsc::channel(4);
    // ZIP writing is synchronous. Limit the worker count and let a slow
    // browser put backpressure on both the writer and the active file reader.
    tokio::task::spawn_blocking(move || {
        let _slot = slot;
        if let Err(error) = write_files(&web, &session, ids, &tx) {
            let _ = tx.blocking_send(Err(error));
        }
    });
    let response = Response::builder()
        .header(http::header::CONTENT_TYPE, "application/zip")
        .header(
            http::header::CONTENT_DISPOSITION,
            "attachment; filename=\"Kaze.zip\"",
        )
        .header(http::header::CACHE_CONTROL, "no-store")
        .body(StreamBody::new(ReceiverStream::new(rx)).boxed())
        .expect("constant archive headers");
    Ok(response)
}

type Sender = mpsc::Sender<io::Result<Frame<Bytes>>>;

struct BodyWriter<'a>(&'a Sender);

impl Write for BodyWriter<'_> {
    fn write(&mut self, bytes: &[u8]) -> io::Result<usize> {
        let count = bytes.len().min(128 * 1024);
        if count != 0 {
            self.0
                .blocking_send(Ok(Frame::data(Bytes::copy_from_slice(&bytes[..count]))))
                .map_err(|_| io::ErrorKind::BrokenPipe)?;
        }
        Ok(count)
    }

    fn flush(&mut self) -> io::Result<()> {
        Ok(())
    }
}

fn write_files(
    web: &WebDownloadState,
    session: &str,
    ids: Vec<String>,
    tx: &Sender,
) -> io::Result<()> {
    let runtime = tokio::runtime::Handle::current();
    let mut writer = BufWriter::with_capacity(64 * 1024, BodyWriter(tx));
    let mut zip = ZipWriter::new_stream(&mut writer);
    let mut used = HashSet::new();
    for id in ids {
        let file = &web.files[&id];
        let mut options = SimpleFileOptions::default()
            .compression_method(CompressionMethod::Stored)
            .large_file(file.size >= u32::MAX as u64);
        if let Some(date) = file
            .metadata
            .as_ref()
            .and_then(|m| m.modified_time())
            .and_then(|t| {
                let dt = time::OffsetDateTime::from(t);
                zip::DateTime::try_from(time::PrimitiveDateTime::new(dt.date(), dt.time())).ok()
            })
        {
            options = options.last_modified_time(date);
        }
        let path = entry_name(&file.file_name, &mut used);
        zip.start_file(path, options)?;
        let mut stream = runtime.block_on(async {
            tokio::select! {
                biased;
                _ = tx.closed() => Err(io::Error::from(io::ErrorKind::BrokenPipe)),
                result = request_content(web, session, &id, file) => result.map_err(io::Error::other).map(|file| file.into_stream()),
            }
        })?;
        let mut remaining = file.size;
        while let Some(chunk) = runtime.block_on(async {
            tokio::select! {
                biased;
                _ = tx.closed() => Some(Err(io::Error::from(io::ErrorKind::BrokenPipe))),
                chunk = stream.next() => chunk,
            }
        }) {
            let chunk = chunk?;
            remaining = remaining
                .checked_sub(chunk.len() as u64)
                .ok_or_else(|| io::Error::from(io::ErrorKind::InvalidData))?;
            zip.write_all(&chunk)?;
        }
        if remaining != 0 {
            return Err(io::Error::from(io::ErrorKind::UnexpectedEof));
        }
    }
    zip.finish()?;
    writer.flush()
}

fn entry_name(name: &str, used: &mut HashSet<String>) -> String {
    let mut parts: Vec<_> = name
        .split(['/', '\\'])
        .filter(|part| !matches!(*part, "" | "." | ".."))
        .map(|part| sanitize(part, Rules::Universal))
        .collect();
    let leaf = parts.pop().unwrap_or_else(|| "file".to_owned());
    let prefix = if parts.is_empty() {
        String::new()
    } else {
        format!("{}/", parts.join("/"))
    };
    let mut path = format!("{prefix}{leaf}");
    let mut index = 1;
    while !used.insert(path.to_lowercase()) {
        index += 1;
        let renamed = sanitize(&format!("{index} - {leaf}"), Rules::Universal);
        path = format!("{prefix}{renamed}");
    }
    path
}
