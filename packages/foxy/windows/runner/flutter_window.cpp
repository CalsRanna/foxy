#include "flutter_window.h"

#include <flutter/standard_method_codec.h>

#include <optional>
#include <set>
#include <string>

#include "flutter/generated_plugin_registrant.h"
#include "utils.h"

namespace {

int CALLBACK EnumFontFamiliesCallback(const LOGFONTW* logical_font,
                                      const TEXTMETRICW* /*metrics*/,
                                      DWORD /*font_type*/,
                                      LPARAM lparam) {
  if (logical_font == nullptr || lparam == 0) {
    return 1;
  }
  const wchar_t* face_name = logical_font->lfFaceName;
  if (face_name[0] == L'\0' || face_name[0] == L'@') {
    return 1;
  }
  auto* families = reinterpret_cast<std::set<std::string>*>(lparam);
  std::string utf8 = Utf8FromUtf16(face_name);
  if (!utf8.empty()) {
    families->insert(std::move(utf8));
  }
  return 1;
}

flutter::EncodableList ListSystemFontFamilies() {
  std::set<std::string> families;
  HDC hdc = GetDC(nullptr);
  if (hdc != nullptr) {
    LOGFONTW lf{};
    lf.lfCharSet = DEFAULT_CHARSET;
    EnumFontFamiliesExW(hdc, &lf, EnumFontFamiliesCallback,
                        reinterpret_cast<LPARAM>(&families), 0);
    ReleaseDC(nullptr, hdc);
  }

  flutter::EncodableList result;
  result.reserve(families.size());
  for (const auto& family : families) {
    flutter::EncodableMap entry;
    entry[flutter::EncodableValue("family")] = flutter::EncodableValue(family);
    entry[flutter::EncodableValue("displayName")] =
        flutter::EncodableValue(family);
    result.emplace_back(std::move(entry));
  }
  return result;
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
  RegisterSystemFontsChannel();
  SetChildContent(flutter_controller_->view()->GetNativeWindow());

  flutter_controller_->engine()->SetNextFrameCallback([&]() {
    this->Show();
  });

  // Flutter can complete the first frame before the "show window" callback is
  // registered. The following call ensures a frame is pending to ensure the
  // window is shown. It is a no-op if the first frame hasn't completed yet.
  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::OnDestroy() {
  system_fonts_channel_.reset();
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

void FlutterWindow::RegisterSystemFontsChannel() {
  system_fonts_channel_ =
      std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
          flutter_controller_->engine()->messenger(), "foxy/system_fonts",
          &flutter::StandardMethodCodec::GetInstance());
  system_fonts_channel_->SetMethodCallHandler(
      [](const flutter::MethodCall<flutter::EncodableValue>& call,
         std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>>
             result) {
        if (call.method_name() == "listFontFamilies") {
          result->Success(flutter::EncodableValue(ListSystemFontFamilies()));
        } else {
          result->NotImplemented();
        }
      });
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
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
