#ifndef RUNNER_CLIPBOARD_FILES_H_
#define RUNNER_CLIPBOARD_FILES_H_

#include <windows.h>

#include <optional>
#include <string>
#include <vector>

// An empty list means another clipboard format can be tried. A failed read
// must not silently change a file selection into a text transfer.
std::optional<std::vector<std::wstring>> ReadClipboardFiles(HWND owner);
bool WriteClipboardFiles(HWND owner, const std::vector<std::wstring>& paths);

#endif  // RUNNER_CLIPBOARD_FILES_H_
