import 'package:flutter/material.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/locale/database_locale_editor.dart';
import 'package:foxy/shared/ui/picker/locale/dbc_locale_field_editor.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Locale-field picker: ShadInput + globe button.
///
/// Dispatches by [delegate] type to [DatabaseLocaleEditor] or
/// [DbcLocaleFieldEditor]. The globe button is disabled for new records
/// (null [entry]).
class FoxyLocalePicker extends StatefulWidget {
  /// Primary key of the owning record; disables the globe button when
  /// null.
  final int? entry;

  /// Composite primary key of the owning record, for delegates keyed by
  /// more than one column ([CompositeKeyLocaleEditorDelegate]).
  ///
  /// When provided, the globe button is enabled even if [entry] is null,
  /// and the composite key (instead of [entry]) is passed to the delegate.
  final Object? ownerKey;

  /// Controller of the main input (held by the ViewModel; backfills the
  /// main-language value).
  final StringFieldController controller;

  /// Title of the locale-edit dialog.
  final String title;

  /// Placeholder of the main input.
  final String? placeholder;

  /// Data/persistence config.
  final FoxyLocaleEditorDelegate delegate;

  /// Callback after a successful DBC-field save, syncing the ViewModel
  /// Entity with the main-language Controller.
  ///
  /// Only called when [DbcLocaleFieldEditorDelegate] saves successfully.
  final void Function(List<DbcLocaleFieldValue> values)? onSaved;

  const FoxyLocalePicker({
    super.key,
    required this.entry,
    required this.controller,
    required this.title,
    required this.delegate,
    this.ownerKey,
    this.placeholder,
    this.onSaved,
  });

  @override
  State<FoxyLocalePicker> createState() => _FoxyLocalePickerState();
}

class _FoxyLocalePickerState extends State<FoxyLocalePicker> {
  var _dialogOpen = false;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final showLocaleButton =
            widget.delegate is DbcLocaleFieldEditorDelegate ||
            GetIt.instance.get<FoxyStateViewModel>().localeEnabled.value;
        final canOpen = widget.entry != null || widget.ownerKey != null;
        final colors = FoxyTheme.colorsOf(context);
        Widget? trailing;
        if (showLocaleButton) {
          trailing = FoxyIconButton.ghost(
            icon: HugeIcons.strokeRoundedGlobe,
            size: FoxyIconButtonSize.xs,
            enabled: canOpen,
            semanticLabel: canOpen
                ? context.t.shared.localePicker.editTranslations
                : context
                      .t
                      .shared
                      .localePicker
                      .saveTheRecordBeforeEditingTranslations,
            foregroundColor: colors.mutedForeground,
            onPressed: _openLocaleDialog,
          );
        }
        return ShadInput(
          controller: widget.controller.controller,
          placeholder: Text(widget.placeholder ?? ''),
          trailing: trailing,
        );
      },
    );
  }

  Future<void> _openLocaleDialog() async {
    if (_dialogOpen) return;
    final entry = widget.entry;
    final ownerKey = widget.ownerKey;
    if (entry == null && ownerKey == null) return;

    _dialogOpen = true;
    try {
      switch (widget.delegate) {
        case CompositeKeyLocaleEditorDelegate(
          :final fields,
          :final fieldLabels,
          :final onLoad,
          :final onSave,
        ):
          final owningKey = ownerKey;
          if (owningKey == null) return;
          await DatabaseLocaleEditor.show(
            context,
            title: () => widget.title,
            entry: 0,
            fields: fields,
            fieldLabels: fieldLabels,
            onLoad: () => onLoad(owningKey),
            onSave: (changes) => onSave(owningKey, changes),
          );
        case DatabaseLocaleEditorDelegate(
          :final fields,
          :final fieldLabels,
          :final onLoad,
          :final onSave,
        ):
          if (entry == null) return;
          await DatabaseLocaleEditor.show(
            context,
            title: () => widget.title,
            entry: entry,
            fields: fields,
            fieldLabels: fieldLabels,
            onLoad: () => onLoad(entry),
            onSave: (changes) => onSave(entry, changes),
          );
        case DbcLocaleFieldEditorDelegate(
          :final field,
          :final onLoad,
          :final onSave,
        ):
          if (entry == null) return;
          final saved = await DbcLocaleFieldEditor.show(
            context,
            title: () => widget.title,
            entry: entry,
            field: field,
            // Merge the main-input draft: avoids "main box edited but not
            // saved → dialog only changes other languages → old zhCN from the
            // DB is written back and wipes the main box".
            onLoad: () async {
              final loaded = await onLoad(entry);
              return loaded.withPrimaryDraft(widget.controller.collect());
            },
            onSave: (values) => onSave(entry, values),
          );
          if (!mounted) return;
          if (saved != null) {
            widget.onSaved?.call(saved);
          }
      }
    } finally {
      _dialogOpen = false;
    }
  }
}
