import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/shared/ui/dialog/dialog_content_height.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals.dart';

export 'package:foxy/shared/ui/dialog/dialog_content_height.dart';

/// Reports failures from operations that handle exceptions in the view model.
/// Each signal change is handled once, independently of widget rebuilds.
mixin DialogErrorState<T extends StatefulWidget> on State<T> {
  late final void Function() _unsubscribeError;

  ReadonlySignal<FoxyMessage?> get dialogError;

  FoxyMessage? get dialogFailure => null;
  bool get showInitialDialogError => false;

  @override
  void dispose() {
    _unsubscribeError();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    var first = true;
    _unsubscribeError = dialogError.subscribe((message) {
      final show = !first || showInitialDialogError;
      first = false;
      if (!show || message == null) return;
      final failure = dialogFailure;
      final binding = WidgetsBinding.instance;
      binding.addPostFrameCallback((_) {
        if (!mounted) return;
        if (failure == null) {
          DialogUtil.instance.errorMessage(message);
        } else {
          DialogUtil.instance.errorMessage(failure);
        }
      });
      binding.ensureVisualUpdate();
    });
  }
}

/// Standard dialog width tiers (multiples of 240 logical pixels).
enum DialogSize {
  /// Compact loading/status pill (max width, shrinks to content).
  small(240),

  /// Confirmation, alert, error, reminder, and single-step workflow dialogs.
  medium(480),

  /// Form, picker, locale editor, wizard, detail, and quick-jump dialogs.
  large(720);

  final double width;
  const DialogSize(this.width);
}

/// Foxy dialog entry point: uniform sizing, project-wide behaviors, and
/// singleton dialog service.
///
/// Static members are the shared dialog toolkit ([constraints], [show]);
/// instance members are the dialog service ([alert], [confirm], [error]...).
class DialogUtil {
  static final instance = DialogUtil._();

  /// Dialog max height = screen height × this ratio.
  static const maxHeightRatio = 0.8;

  static const _horizontalViewportMargin = 32.0;

  final _errors = Queue<FoxyMessage>();

  DialogUtil._();

  /// Shows a blocking notice dialog; returns after the user clicks "OK".
  ///
  /// Does not implicitly pop the stack top; callers should close temporary
  /// dialogs such as loading first.
  Future<void> alert({required String title, required String message}) async {
    final context = FoxyRouter.router.navigatorKey.currentContext!;
    if (!context.mounted) return;

    await show<void>(
      context: context,
      builder: (context) {
        // DialogUtil is the sanctioned wrapper for alert dialogs.
        // ignore: foxy_lint/no_bare_shad_dialog
        return ShadDialog.alert(
          title: Text(title),
          description: SelectionArea(child: Text(message)),
          constraints: constraints(context, size: DialogSize.medium),
          actionsAxis: Axis.horizontal,
          actionsMainAxisSize: MainAxisSize.max,
          expandActionsWhenTiny: false,
          actions: [
            FoxyButton(
              child: Text(context.t.common.confirm),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  Future<bool> confirm({
    BuildContext? context,
    required String title,
    String? description,
    String? confirmText,
    String? cancelText,
    bool destructive = false,
  }) async {
    final targetContext =
        context ?? FoxyRouter.router.navigatorKey.currentContext!;
    final result = await show<bool>(
      context: targetContext,
      builder: (context) {
        // DialogUtil is the sanctioned wrapper for confirmation dialogs.
        // ignore: foxy_lint/no_bare_shad_dialog
        return ShadDialog.alert(
          title: Text(title),
          description: description != null ? Text(description) : null,
          constraints: constraints(context, size: DialogSize.medium),
          actionsAxis: Axis.horizontal,
          actionsMainAxisSize: MainAxisSize.max,
          expandActionsWhenTiny: false,
          actions: [
            FoxyButton.outline(
              child: Text(cancelText ?? context.t.common.cancel),
              onPressed: () => Navigator.of(context).pop(false),
            ),
            if (destructive)
              FoxyButton.destructive(
                child: Text(confirmText ?? context.t.common.confirm),
                onPressed: () => Navigator.of(context).pop(true),
              )
            else
              FoxyButton(
                child: Text(confirmText ?? context.t.common.confirm),
                onPressed: () => Navigator.of(context).pop(true),
              ),
          ],
        );
      },
    );
    return result ?? false;
  }

  /// For multi-step operations that need their own validation and rollback.
  /// Ordinary table rows use [deleteRecord].
  Future<bool> confirmDelete() {
    final context = FoxyRouter.router.navigatorKey.currentContext!;
    return confirm(
      title: context.t.common.confirmDeletion,
      description: context.t.shared.dialogUtil.confirmDeleteDescription,
      confirmText: context.t.common.delete,
      destructive: true,
    );
  }

  Future<void> copyRecord(BuildContext context, Future<void> Function() copy) =>
      _runRecordAction(
        context,
        copy,
        action: context.t.common.copy,
        confirmation: confirm(
          title: context.t.common.confirmCopy,
          description: context.t.shared.dialogUtil.confirmCopyRecord,
          confirmText: context.t.common.copy,
        ),
      );

  Future<void> deleteRecord(
    BuildContext context,
    Future<void> Function() destroy,
  ) => _runRecordAction(
    context,
    destroy,
    action: context.t.common.delete,
    confirmation: confirmDelete(),
  );

  Future<void> dismiss() async {
    final navigator = Navigator.of(
      FoxyRouter.router.navigatorKey.currentContext!,
      rootNavigator: true,
    );
    if (navigator.canPop()) navigator.pop();
  }

  void error(String error) => errorMessage(FoxyTexts.msg.errors.detail(error));

  void errorMessage(FoxyMessage error) {
    _errors.addLast(error);
    if (_errors.length == 1) unawaited(_showErrors());
  }

  void loading({String? message}) {
    final context = FoxyRouter.router.navigatorKey.currentContext!;
    show<void>(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        final colors = FoxyTheme.colorsOf(context);
        return PopScope(
          canPop: false,
          // Lightweight loading capsule intentionally bypasses FoxyDialog.
          // ignore: foxy_lint/no_bare_shad_dialog
          child: ShadDialog(
            closeIcon: const SizedBox.shrink(),
            constraints: constraints(context, size: DialogSize.small),
            padding: const EdgeInsets.symmetric(
              horizontal: FoxyTheme.spacingXl,
              vertical: FoxyTheme.spacingLg,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: FoxyTheme.spacingSm,
              children: [
                const FoxyLoadingIndicator(size: 18),
                Flexible(
                  child: Text(
                    message ?? context.t.common.loading,
                    style: TextStyle(
                      fontSize: FoxyTheme.fontSizeBody,
                      color: colors.foreground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void success(String message) => _success(Text(message));

  void successMessage(FoxyMessage message) =>
      _success(Builder(builder: (context) => Text(context.t.resolve(message))));

  Future<void> _runRecordAction(
    BuildContext context,
    Future<void> Function() write, {
    required String action,
    required Future<bool> confirmation,
  }) async {
    if (!await confirmation || !context.mounted) return;
    try {
      await write();
    } catch (exception) {
      if (context.mounted) {
        errorMessage(
          FoxyTexts.msg.shared.dialogUtil.failed(
            action: action,
            reason: FoxyExceptions.describe(exception),
          ),
        );
      }
      return;
    }
    if (context.mounted) {
      successMessage(FoxyTexts.msg.shared.dialogUtil.succeeded(action));
    }
  }

  Future<void> _showErrors() async {
    while (_errors.isNotEmpty) {
      final error = _errors.first;
      final context = FoxyRouter.router.navigatorKey.currentContext;
      try {
        if (context == null || !context.mounted) continue;
        await show<void>(
          context: context,
          barrierDismissible: false,
          builder: (context) => errorDialog(context, context.t.resolve(error)),
        );
      } finally {
        _errors.removeFirst();
      }
    }
  }

  void _success(Widget content) {
    final context = FoxyRouter.router.navigatorKey.currentContext;
    if (context == null || !context.mounted) return;
    // DialogUtil.success is the sole sanctioned toast entrypoint.
    // ignore: foxy_lint/no_bare_shad_sonner
    ShadSonner.of(context).show(ShadToast(description: content));
  }

  /// Uniform dialog constraints: width tier from [size] (fixed for
  /// [DialogSize.medium] and [DialogSize.large], clamped to the viewport; max
  /// width for [DialogSize.small]) and maxHeight by screen ratio snapped to an
  /// integer with matching viewport parity so centered dialogs stay aligned on
  /// crisp physical pixels.
  ///
  /// Every business dialog's [ShadDialog.constraints] should use this
  /// function, keeping width and max height consistent project-wide.
  static BoxConstraints constraints(
    BuildContext context, {
    DialogSize size = DialogSize.large,
  }) {
    final screenSize = MediaQuery.sizeOf(context);
    final screenHeight = screenSize.height;
    var maxHeight = (screenHeight * maxHeightRatio).floor();
    if (maxHeight > 1 && (screenHeight.floor() - maxHeight).isOdd) {
      maxHeight -= 1;
    }
    if (size == DialogSize.small) {
      return BoxConstraints(
        maxWidth: size.width,
        maxHeight: maxHeight.toDouble(),
      );
    }
    final maxAllowedWidth = (screenSize.width - _horizontalViewportMargin)
        .clamp(0.0, size.width);
    final effectiveWidth = maxAllowedWidth > 0 ? maxAllowedWidth : size.width;
    return BoxConstraints(
      minWidth: effectiveWidth,
      maxWidth: effectiveWidth,
      maxHeight: maxHeight.toDouble(),
    );
  }

  /// Renders the standard blocking error in an existing dialog route.
  static Widget errorDialog(BuildContext context, String message) {
    return PopScope(
      canPop: false,
      // DialogUtil is the sanctioned wrapper for blocking error dialogs.
      // ignore: foxy_lint/no_bare_shad_dialog
      child: ShadDialog.alert(
        title: Text(context.t.common.error),
        description: SelectionArea(child: Text(message)),
        closeIcon: const SizedBox.shrink(),
        constraints: constraints(context, size: DialogSize.medium),
        actionsAxis: Axis.horizontal,
        actionsMainAxisSize: MainAxisSize.max,
        expandActionsWhenTiny: false,
        actions: [
          FoxyButton(
            child: Text(context.t.common.confirm),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  static WidgetBuilder formPickerBuilder(
    BuildContext field,
    Widget Function(String? title) builder,
  ) {
    Widget picker(FoxyTexts texts) {
      final label = field.findAncestorWidgetOfExactType<FoxyFormItem>()?.label;
      if (label == null || label.isEmpty) return builder(null);
      final terms = texts.shared.dialogUtil;
      return builder(
        label.toLowerCase().endsWith(terms.pickerTitle.toLowerCase())
            ? label
            : terms.pickerTitleWithLabel(label),
      );
    }

    return localizedPickerBuilder(field, picker);
  }

  /// Computes a stable list-panel height from the unfiltered [totalCount],
  /// clamped between [DialogContentHeight.small] (120) and
  /// [DialogContentHeight.large] (360) so small lists stay compact and
  /// filtering never resizes the dialog.
  static double listHeight(
    int totalCount, {
    double rowHeight = 42,
    double headerHeight = 42,
  }) {
    return (headerHeight + totalCount * rowHeight + 2).clamp(
      DialogContentHeight.small,
      DialogContentHeight.large,
    );
  }

  /// A dialog route can rebuild before the form beneath it. Re-read the
  /// translated field and options after the form has applied the new edition.
  static WidgetBuilder localizedPickerBuilder(
    BuildContext field,
    Widget Function(FoxyTexts texts) picker,
  ) {
    var edition = field.t;
    var child = picker(edition);
    return (_) => StatefulBuilder(
      builder: (context, update) {
        final texts = context.t;
        if (texts != edition) {
          edition = texts;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!context.mounted || !field.mounted || edition != texts) return;
            update(() => child = picker(texts));
          });
        }
        return child;
      },
    );
  }

  /// Shows a dialog, wrapping [showShadDialog] with the project's default
  /// behavior.
  ///
  /// ## Differences from [showShadDialog]
  /// - **`opaque` defaults to `false`**: keeps the page below visible, the
  ///   barrier being a mere translucent overlay. `shadcn_ui` 0.55+ changed
  ///   the default to `true`, which stops the whole background from drawing
  ///   — looking like "black screen + dialog only".
  ///
  /// Business code should call this function instead of [showShadDialog]
  /// directly.
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    Color? barrierColor,
    String barrierLabel = '',
    bool useRootNavigator = true,
    RouteSettings? routeSettings,
    Offset? anchorPoint,
    ShadDialogVariant variant = ShadDialogVariant.primary,

    /// Whether the route below is obscured. Foxy defaults to `false` (see
    /// the function docs).
    bool opaque = false,
  }) {
    return showShadDialog<T>(
      context: context,
      builder: builder,
      barrierDismissible: barrierDismissible,
      barrierColor:
          barrierColor ?? FoxyTheme.colorsOf(context).dialogBarrierColor,
      barrierLabel: barrierLabel,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
      anchorPoint: anchorPoint,
      variant: variant,
      opaque: opaque,
    );
  }
}
