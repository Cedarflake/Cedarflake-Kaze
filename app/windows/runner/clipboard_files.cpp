#include "clipboard_files.h"

#include <shlobj.h>

#include <algorithm>
#include <filesystem>
#include <memory>
#include <utility>

namespace {

class ClipboardAccess {
 public:
  explicit ClipboardAccess(HWND owner) : opened(owner && OpenClipboard(owner)) {}
  ~ClipboardAccess() {
    if (opened) CloseClipboard();
  }
  ClipboardAccess(const ClipboardAccess&) = delete;
  ClipboardAccess& operator=(const ClipboardAccess&) = delete;
  const bool opened;
};

constexpr size_t kPathLimit = 32768;

}  // namespace

std::optional<std::vector<std::wstring>> ReadClipboardFiles(HWND owner) {
  ClipboardAccess access(owner);
  if (!access.opened) return std::nullopt;
  std::vector<std::wstring> paths;
  if (!IsClipboardFormatAvailable(CF_HDROP)) return paths;
  const auto drop = static_cast<HDROP>(GetClipboardData(CF_HDROP));
  if (!drop) return std::nullopt;
  const UINT count = DragQueryFileW(drop, 0xFFFFFFFF, nullptr, 0);
  if (count == 0 || count > 4096) return std::nullopt;
  paths.reserve(count);
  for (UINT i = 0; i < count; ++i) {
    const UINT length = DragQueryFileW(drop, i, nullptr, 0);
    if (length == 0 || length >= kPathLimit) return std::nullopt;
    std::wstring path(length + 1, L'\0');
    if (DragQueryFileW(drop, i, path.data(), length + 1) != length) {
      return std::nullopt;
    }
    path.resize(length);
    paths.push_back(std::move(path));
  }
  return paths;
}

bool WriteClipboardFiles(HWND owner, const std::vector<std::wstring>& paths) {
  if (paths.empty() || paths.size() > 64) return false;
  size_t chars = 1;
  for (const auto& path : paths) {
    if (path.size() >= kPathLimit || path.find(L'\0') != std::wstring::npos ||
        !std::filesystem::path(path).is_absolute()) {
      return false;
    }
    chars += path.size() + 1;
  }
  // Allocate and validate the entire double-NUL-terminated DROPFILES payload
  // before replacing the clipboard. Windows owns it only on successful set.
  const size_t bytes = sizeof(DROPFILES) + chars * sizeof(wchar_t);
  std::unique_ptr<void, decltype(&GlobalFree)> memory(GlobalAlloc(GHND, bytes),
                                                      GlobalFree);
  if (!memory) return false;
  auto* drop = static_cast<DROPFILES*>(GlobalLock(memory.get()));
  if (!drop) return false;
  drop->pFiles = sizeof(DROPFILES);
  drop->fWide = TRUE;
  auto* out = reinterpret_cast<wchar_t*>(drop + 1);
  for (const auto& path : paths) {
    out = std::copy(path.begin(), path.end(), out) + 1;
  }
  GlobalUnlock(memory.get());

  ClipboardAccess access(owner);
  if (!access.opened || !EmptyClipboard() ||
      !SetClipboardData(CF_HDROP, memory.get())) {
    return false;
  }
  memory.release();
  return true;
}
