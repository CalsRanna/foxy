import 'package:flutter/material.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_field_help_resolver.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals_flutter/signals_flutter.dart';

/// Uniform shell for business form dialogs (sub-table create/edit).
///
/// Thin specialization of [FoxyDialog] that pairs standard form dialog layout
/// with [saveActions] and automatically locks dialog dismissal while a save is
/// in flight. Use it as the `builder` result of [DialogUtil.show].
class FoxyFormDialog extends StatefulWidget {
  final String title;
  final String? description;
  final String? tableName;
  final ReadonlySignal<bool>? submitting;
  final bool dismissible;

  /// Dialog footer, rendered by [ShadDialog.actions]: right-aligned, pinned
  /// to the bottom while the content scrolls.
  ///
  /// Footer buttons belong here rather than at the end of [child], which
  /// scrolls out of view on long forms. Order is cancel first, primary
  /// action last; [saveActions] builds the common pair.
  final List<Widget> actions;
  final Widget child;

  const FoxyFormDialog({
    super.key,
    required this.title,
    this.description,
    this.tableName,
    this.submitting,
    this.dismissible = true,
    this.actions = const [],
    required this.child,
  });

  @override
  State<FoxyFormDialog> createState() => _FoxyFormDialogState();

  /// Footer for the standard "cancel + save" sub-table dialog.
  ///
  /// Reports failures through [DialogUtil.error] and closes with a success
  /// toast, so every sub-table dialog ends the same way instead of each
  /// view re-implementing the try/catch/pop sequence.
  ///
  /// Coordinates with an enclosing [FoxyFormDialog] to lock dismissal and
  /// prevent duplicate submissions while [onSubmit] is running, restoring all
  /// actions and dismiss behavior if the save fails.
  static List<Widget> saveActions({
    /// Context of the dialog itself; used to close it.
    required BuildContext context,
    required ReadonlySignal<bool> submitting,
    required Future<void> Function() onSubmit,
    bool editing = false,
  }) {
    return [
      _FoxyFormDialogCancelAction(
        dialogContext: context,
        submitting: submitting,
      ),
      _FoxyFormDialogSubmitAction(
        dialogContext: context,
        submitting: submitting,
        onSubmit: onSubmit,
        editing: editing,
      ),
    ];
  }
}

abstract interface class _FoxyFormDialogAction {
  ReadonlySignal<bool> get submitting;
}

class _FoxyFormDialogCancelAction extends StatelessWidget
    implements _FoxyFormDialogAction {
  final BuildContext dialogContext;
  @override
  final ReadonlySignal<bool> submitting;

  const _FoxyFormDialogCancelAction({
    required this.dialogContext,
    required this.submitting,
  });

  @override
  Widget build(BuildContext context) {
    final scope = _FoxyFormDialogScope.maybeOf(context);
    return SignalBuilder(
      builder: (_) {
        final busy = submitting.value || (scope?.inFlight.value ?? false);
        return FoxyButton.outline(
          enabled: !busy,
          onPressed: () {
            if (submitting.peek() || (scope?.inFlight.peek() ?? false)) return;
            Navigator.of(dialogContext).pop();
          },
          child: Text(context.t.common.cancel),
        );
      },
    );
  }
}

class _FoxyFormDialogScope extends InheritedWidget {
  final ReadonlySignal<bool> inFlight;
  final ValueChanged<bool> setInFlight;

  const _FoxyFormDialogScope({
    required this.inFlight,
    required this.setInFlight,
    required super.child,
  });

  @override
  bool updateShouldNotify(_FoxyFormDialogScope oldWidget) {
    return inFlight != oldWidget.inFlight ||
        setInFlight != oldWidget.setInFlight;
  }

  static _FoxyFormDialogScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_FoxyFormDialogScope>();
  }
}

class _FoxyFormDialogState extends State<FoxyFormDialog> {
  final _inFlight = signal(false);

  ReadonlySignal<bool>? get _effectiveSubmitting {
    return widget.submitting ??
        widget.actions
            .whereType<_FoxyFormDialogAction>()
            .firstOrNull
            ?.submitting;
  }

  @override
  Widget build(BuildContext context) {
    final externalSubmitting = _effectiveSubmitting;
    return _FoxyFormDialogScope(
      inFlight: _inFlight,
      setInFlight: _setInFlight,
      child: SignalBuilder(
        builder: (_) {
          final busy = _inFlight.value || (externalSubmitting?.value ?? false);
          return FoxyDialog(
            title: widget.title,
            description: widget.description,
            dismissible: widget.dismissible && !busy,
            actions: widget.actions,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final table = widget.tableName;
                final resolver =
                    table != null &&
                        GetIt.instance.isRegistered<FoxyFieldHelpResolver>()
                    ? GetIt.instance.get<FoxyFieldHelpResolver>().localized(
                        context.t,
                      )
                    : null;
                final content = resolver == null || table == null
                    ? widget.child
                    : FoxyFormHelpScope(
                        resolve: (child, fieldKey) =>
                            resolver.resolveForWidget(table, child, fieldKey),
                        child: widget.child,
                      );
                // Keep the three fields inline even when the viewport shrinks.
                const minWidth =
                    3 * FoxyFormItem.minInlineWidth + 2 * FoxyTheme.spacingSm;
                if (constraints.maxWidth >= minWidth) return content;
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(width: minWidth, child: content),
                );
              },
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _inFlight.dispose();
    super.dispose();
  }

  void _setInFlight(bool value) {
    if (!mounted) return;
    _inFlight.value = value;
  }
}

class _FoxyFormDialogSubmitAction extends StatefulWidget
    implements _FoxyFormDialogAction {
  final BuildContext dialogContext;
  @override
  final ReadonlySignal<bool> submitting;
  final Future<void> Function() onSubmit;
  final bool editing;

  const _FoxyFormDialogSubmitAction({
    required this.dialogContext,
    required this.submitting,
    required this.onSubmit,
    required this.editing,
  });

  @override
  State<_FoxyFormDialogSubmitAction> createState() =>
      _FoxyFormDialogSubmitActionState();
}

class _FoxyFormDialogSubmitActionState
    extends State<_FoxyFormDialogSubmitAction> {
  final _localInFlight = signal(false);

  @override
  Widget build(BuildContext context) {
    final scope = _FoxyFormDialogScope.maybeOf(context);
    final inFlight = scope?.inFlight ?? _localInFlight;
    return SignalBuilder(
      builder: (_) {
        final busy = widget.submitting.value || inFlight.value;
        return FoxyButton(
          enabled: !busy,
          onPressed: () => _handleSubmit(scope),
          child: Text(
            busy
                ? (widget.editing
                      ? context.t.shared.formDialog.updating
                      : context.t.common.saving)
                : (widget.editing
                      ? context.t.common.update
                      : context.t.common.save),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _localInFlight.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit(_FoxyFormDialogScope? scope) async {
    final inFlight = scope?.inFlight ?? _localInFlight;
    if (widget.submitting.peek() || inFlight.peek()) return;
    _setInFlight(scope, true);
    var succeeded = false;
    try {
      await widget.onSubmit();
      succeeded = true;
    } catch (error) {
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.saveFailed(FoxyExceptions.describe(error)),
      );
      return;
    } finally {
      if (!succeeded) {
        _setInFlight(scope, false);
      }
    }
    if (!widget.dialogContext.mounted) return;
    DialogUtil.instance.successMessage(FoxyTexts.msg.common.saveSuccess);
    Navigator.of(widget.dialogContext).pop();
  }

  void _setInFlight(_FoxyFormDialogScope? scope, bool value) {
    if (scope != null) {
      scope.setInFlight(value);
      return;
    }
    if (!mounted) return;
    _localInFlight.value = value;
  }
}
