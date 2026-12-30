import 'package:flutter/widgets.dart';
import 'package:foxy/shared/state/foxy_language_mode.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';

class SettingLanguageModeSelector extends StatelessWidget {
  final FoxyLanguageMode value;
  final bool enabled;
  final ValueChanged<FoxyLanguageMode> onChanged;

  const SettingLanguageModeSelector({
    super.key,
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return FoxySegmentedControl<FoxyLanguageMode>(
      value: value,
      enabled: enabled,
      options: FoxyLanguageMode.values
          .map(
            (mode) => FoxySegmentedOption(
              value: mode,
              label: context.t.resolve(_label(mode)),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }

  static FoxyMessage _label(FoxyLanguageMode mode) => switch (mode) {
    FoxyLanguageMode.system => FoxyConstMessages.languageSystem,
    FoxyLanguageMode.zh => FoxyConstMessages.languageOfficialZh,
    FoxyLanguageMode.en => FoxyConstMessages.languageOfficialEn,
  };
}
