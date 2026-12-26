#include "flutter_window.h"

#include <flutter/event_channel.h>
#include <flutter/event_stream_handler_functions.h>
#include <flutter/method_channel.h>
#include <flutter/standard_method_codec.h>
#include <winrt/base.h>

#include <optional>
#include <utility>

#include "clipboard_files.h"
#include "flutter/generated_plugin_registrant.h"

namespace {

using Value = flutter::EncodableValue;
using List = flutter::EncodableList;

void RegisterClipboardFiles(flutter::BinaryMessenger* messenger, HWND owner) {
  flutter::MethodChannel<Value> channel(
      messenger, "kaze/clipboard", &flutter::StandardMethodCodec::GetInstance());
  channel.SetMethodCallHandler([owner](const auto& call, auto result) {
    if (call.method_name() == "readFiles") {
      const auto paths = ReadClipboardFiles(owner);
      if (!paths) {
        result->Error("unavailable", "Clipboard file list unavailable");
        return;
      }
      List files;
      for (const auto& path : *paths) {
        files.emplace_back(winrt::to_string(path));
      }
      result->Success(Value(std::move(files)));
    } else if (call.method_name() == "writeFiles") {
      const auto* files = std::get_if<List>(call.arguments());
      if (!files) {
        result->Success(Value(false));
        return;
      }
      std::vector<std::wstring> paths;
      for (const auto& item : *files) {
        const auto* path = std::get_if<std::string>(&item);
        if (!path) {
          result->Success(Value(false));
          return;
        }
        paths.emplace_back(winrt::to_hstring(*path));
      }
      result->Success(Value(WriteClipboardFiles(owner, paths)));
    } else {
      result->NotImplemented();
    }
  });
}

}  // namespace

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  RegisterClipboardFiles(flutter_controller_->engine()->messenger(), GetHandle());
  // Subscribe only while an expired file is waiting on the clipboard.
  // No clipboard data crosses this channel.
  using Error = flutter::StreamHandlerError<Value>;
  flutter::EventChannel<Value> channel(flutter_controller_->engine()->messenger(),
                                       "kaze/clipboard/changes",
                                       &flutter::StandardMethodCodec::GetInstance());
  channel.SetStreamHandler(std::make_unique<flutter::StreamHandlerFunctions<Value>>(
      [this](const Value*, std::unique_ptr<flutter::EventSink<Value>> sink)
          -> std::unique_ptr<Error> {
        StopClipboardNotifications();
        if (!AddClipboardFormatListener(GetHandle())) {
          return std::make_unique<Error>("unavailable", "Clipboard notifications unavailable", nullptr);
        }
        clipboard_events_ = std::move(sink);
        return nullptr;
      },
      [this](const Value*) -> std::unique_ptr<Error> {
        StopClipboardNotifications();
        return nullptr;
      }));
  SetChildContent(flutter_controller_->view()->GetNativeWindow());
  return true;
}

void FlutterWindow::StopClipboardNotifications() {
  if (clipboard_events_) {
    RemoveClipboardFormatListener(GetHandle());
    clipboard_events_.reset();
  }
}

void FlutterWindow::OnDestroy() {
  StopClipboardNotifications();
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_CLIPBOARDUPDATE:
      if (clipboard_events_) clipboard_events_->Success();
      return 0;
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
