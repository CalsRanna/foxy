import 'package:flutter/material.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Text-backed input: displays the controller's text.
///
/// The value type lives in the controller ([StringFieldController],
/// [IntFilterFieldController], ...); this widget only renders text. Shows a
/// subtle trailing clear button when configured as a search/filter input
/// ([onSubmitted] provided) and its text is non-empty.
class FoxyStringInput extends StatelessWidget {
  final TextBackedFieldController<Object?> controller;
  final String? placeholder;
  final bool obscureText;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Maximum input length (aligned with the target column width); null =
  /// unlimited.
  /// MySQL non-strict mode silently truncates overlong values and corrupts
  /// data; long text fields should set this to the column width.
  final int? maxLength;

  const FoxyStringInput({
    super.key,
    required this.controller,
    this.placeholder,
    this.obscureText = false,
    this.enabled = true,
    this.maxLength,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final textController = controller.controller;
    final clearable = onSubmitted != null && !obscureText;
    if (!clearable) {
      return ShadInput(
        controller: textController,
        placeholder: Text(placeholder ?? ''),
        obscureText: obscureText,
        enabled: enabled,
        maxLength: maxLength,
        textInputAction: onSubmitted != null ? TextInputAction.search : null,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
      );
    }

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: textController,
      builder: (context, value, _) {
        final colors = FoxyTheme.colorsOf(context);
        return ShadInput(
          controller: textController,
          placeholder: Text(placeholder ?? ''),
          enabled: enabled,
          maxLength: maxLength,
          textInputAction: TextInputAction.search,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          trailing: value.text.isEmpty || !enabled
              ? null
              : ShadButton.ghost(
                  height: FoxyTheme.buttonSizeXs,
                  width: FoxyTheme.buttonSizeXs,
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    textController.clear();
                    onChanged?.call('');
                  },
                  child: Icon(
                    LucideIcons.x,
                    size: FoxyTheme.iconSizeSm,
                    color: colors.mutedForeground,
                  ),
                ),
        );
      },
    );
  }
}
