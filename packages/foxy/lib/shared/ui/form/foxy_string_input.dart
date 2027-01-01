import 'package:flutter/material.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Text-backed input: displays the controller's text.
///
/// The value type lives in the controller ([StringFieldController],
/// [IntFilterFieldController], ...); this widget only renders text.
class FoxyStringInput extends StatelessWidget {
  final TextBackedFieldController<Object?> controller;
  final String? placeholder;
  final bool obscureText;
  final bool enabled;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final Widget? trailing;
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
    this.focusNode,
    this.textInputAction,
    this.trailing,
    this.maxLength,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return ShadInput(
      controller: controller.controller,
      focusNode: focusNode,
      placeholder: Text(placeholder ?? ''),
      obscureText: obscureText,
      enabled: enabled,
      maxLength: maxLength,
      textInputAction:
          textInputAction ??
          (onSubmitted != null ? TextInputAction.search : null),
      trailing: trailing,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
    );
  }
}
