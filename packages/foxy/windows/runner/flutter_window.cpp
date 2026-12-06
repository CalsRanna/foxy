#include "flutter_window.h"

#include <dwrite.h>
#include <flutter/standard_method_codec.h>
#include <wrl/client.h>

#include <map>
#include <optional>
#include <string>

#include "flutter/generated_plugin_registrant.h"
#include "utils.h"

namespace {

std::string ReadLocalizedName(IDWriteLocalizedStrings* names, UINT32 index) {
  UINT32 length = 0;
  if (FAILED(names->GetStringLength(index, &length)) || length == 0) {
    return {};
  }
  std::wstring buffer(length + 1, L'\0');
  if (FAILED(names->GetString(index, buffer.data(), length + 1))) {
    return {};
  }
  return Utf8FromUtf16(buffer.c_str());
}

std::string FindPreferredName(IDWriteLocalizedStrings* names,
                              const wchar_t* preferred_locale) {
  if (names == nullptr || names->GetCount() == 0) {
    return {};
  }
  UINT32 index = 0;
  BOOL exists = FALSE;
  if (preferred_locale != nullptr && preferred_locale[0] != L'\0' &&
      SUCCEEDED(names->FindLocaleName(preferred_locale, &index, &exists)) &&
      exists) {
    std::string value = ReadLocalizedName(names, index);
    if (!value.empty()) {
      return value;
    }
  }
  if (SUCCEEDED(names->FindLocaleName(L"en-us", &index, &exists)) && exists) {
    std::string value = ReadLocalizedName(names, index);
    if (!value.empty()) {
      return value;
    }
  }
  return ReadLocalizedName(names, 0);
}

flutter::EncodableList ListSystemFontFamilies() {
  Microsoft::WRL::ComPtr<IDWriteFactory> factory;
  if (FAILED(DWriteCreateFactory(
          DWRITE_FACTORY_TYPE_SHARED, __uuidof(IDWriteFactory),
          reinterpret_cast<IUnknown**>(factory.GetAddressOf())))) {
    return {};
  }

  Microsoft::WRL::ComPtr<IDWriteFontCollection> collection;
  if (FAILED(factory->GetSystemFontCollection(collection.GetAddressOf(),
                                              TRUE))) {
    return {};
  }

  wchar_t user_locale[LOCALE_NAME_MAX_LENGTH] = {};
  if (GetUserDefaultLocaleName(user_locale, LOCALE_NAME_MAX_LENGTH) == 0) {
    user_locale[0] = L'\0';
  }

  // Group by DirectWrite typographic family so all weights share one entry,
  // matching how Flutter's DirectWrite renderer resolves fontWeight.
  std::map<std::string, std::string> families;
  const UINT32 count = collection->GetFontFamilyCount();
  for (UINT32 i = 0; i < count; ++i) {
    Microsoft::WRL::ComPtr<IDWriteFontFamily> font_family;
    if (FAILED(collection->GetFontFamily(i, font_family.GetAddressOf()))) {
      continue;
    }
    Microsoft::WRL::ComPtr<IDWriteLocalizedStrings> names;
    if (FAILED(font_family->GetFamilyNames(names.GetAddressOf()))) {
      continue;
    }
    std::string family = FindPreferredName(names.Get(), L"en-us");
    if (family.empty() || family[0] == '@') {
      continue;
    }
    std::string display_name = FindPreferredName(names.Get(), user_locale);
    if (display_name.empty()) {
      display_name = family;
    }
    families.emplace(std::move(family), std::move(display_name));
  }

  flutter::EncodableList result;
  result.reserve(families.size());
  for (const auto& [family, display_name] : families) {
    flutter::EncodableMap entry;
    entry[flutter::EncodableValue("family")] = flutter::EncodableValue(family);
    entry[flutter::EncodableValue("displayName")] =
        flutter::EncodableValue(display_name);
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
