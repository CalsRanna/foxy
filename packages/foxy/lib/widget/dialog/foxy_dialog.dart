import 'package:flutter/material.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Standard shell for all business dialogs in Foxy.
///
/// Enforces consistent header pinning, sizing tiers ([DialogSize]), dismissible
/// close-icon/PopScope coupling, and right-aligned footer actions.
class FoxyDialog extends StatelessWidget {
  final String title;
  final String? description;
  final DialogSize size;
  final bool scrollable;
  final bool dismissible;
  final List<Widget> actions;
  final Widget child;

  const FoxyDialog({
    super.key,
    required this.title,
    this.description,
    this.size = DialogSize.large,
    this.scrollable = true,
    this.dismissible = true,
    this.actions = const [],
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    // FoxyDialog is the sanctioned app wrapper around ShadDialog.
    // ignore: foxy_lint/no_bare_shad_dialog
    final dialog = ShadDialog(
      title: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
      description: description != null ? Text(description!) : null,
      titlePinned: true,
      descriptionPinned: true,
      scrollable: scrollable,
      closeIcon: dismissible ? null : const SizedBox.shrink(),
      constraints: DialogUtil.constraints(context, size: size),
      actionsAxis: Axis.horizontal,
      actionsMainAxisSize: MainAxisSize.max,
      expandActionsWhenTiny: false,
      actions: actions,
      child: child,
    );
    if (dismissible) return dialog;
    return PopScope(canPop: false, child: dialog);
  }

  /// Standard body paragraph with uniform line height.
  static Widget body(String text) {
    return Text(text, style: const TextStyle(height: 1.5));
  }

  /// Standard 3-column filter bar shared by list-search dialogs.
  ///
  /// Accepts 1 or 2 filter inputs so every dialog aligns to the same 3-column
  /// grid (219px per column in [DialogSize.large]) with Query/Reset buttons.
  static Widget filterBar({
    required List<Widget> fields,
    required VoidCallback onSearch,
    required VoidCallback onReset,
  }) {
    assert(
      fields.isNotEmpty && fields.length <= 2,
      'FoxyDialog.filterBar accepts 1 or 2 fields.',
    );
    final actionGroup = Row(
      spacing: FoxySpacing.sm,
      children: [
        ShadButton(
          onPressed: onSearch,
          size: ShadButtonSize.sm,
          height: 38,
          child: const Text('查询'),
        ),
        ShadButton.ghost(
          onPressed: onReset,
          size: ShadButtonSize.sm,
          height: 38,
          child: const Text('重置'),
        ),
      ],
    );
    return Row(
      spacing: FoxySpacing.sm,
      children: [
        ...fields.map((field) => Expanded(child: field)),
        Expanded(child: actionGroup),
        if (fields.length == 1) const Expanded(child: SizedBox()),
      ],
    );
  }

  /// Standard filter input for [filterBar]: Enter submits, clear icon clears
  /// the current field only.
  static Widget filterInput({
    required TextEditingController controller,
    required String placeholder,
    required VoidCallback onSubmitted,
    bool autofocus = false,
  }) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final colors = ShadTheme.of(context).colorScheme;
        return ShadInput(
          controller: controller,
          autofocus: autofocus,
          placeholder: Text(placeholder),
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => onSubmitted(),
          trailing: value.text.isEmpty
              ? null
              : ShadButton.ghost(
                  height: 20,
                  width: 20,
                  padding: EdgeInsets.zero,
                  onPressed: controller.clear,
                  child: Icon(
                    LucideIcons.x,
                    size: FoxyIconSize.sm,
                    color: colors.mutedForeground,
                  ),
                ),
        );
      },
    );
  }

  /// Secondary hint text inside dialog content (not for dialog descriptions).
  static Widget hint(BuildContext context, String text) {
    final theme = ShadTheme.of(context);
    return Text(
      text,
      style: theme.textTheme.muted.copyWith(fontSize: FoxyFontSize.small),
    );
  }

  /// Standard loading placeholder locked to [DialogContentHeight.small].
  static Widget loadingPanel(
    BuildContext context, {
    String? label,
    String? detail,
  }) {
    return SizedBox(
      height: DialogContentHeight.small.height,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: FoxySpacing.sm,
          children: [
            const FoxyLoadingIndicator(),
            if (label != null && label.isNotEmpty) Text(label),
            if (detail != null && detail.isNotEmpty) hint(context, detail),
          ],
        ),
      ),
    );
  }

  /// Standard bordered inset container for tables, lists, and preview panels.
  ///
  /// Interactive tables/lists use [ShadColorScheme.card]; read-only previews
  /// (e.g. SQL output, release notes) set [readOnly] to use a muted tint.
  static Widget panel(
    BuildContext context, {
    required Widget child,
    bool readOnly = false,
    double? height,
    EdgeInsetsGeometry? padding,
  }) {
    final colors = ShadTheme.of(context).colorScheme;
    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: readOnly ? colors.muted.withValues(alpha: 0.28) : colors.card,
        borderRadius: BorderRadius.circular(FoxyRadius.md),
        border: Border.all(color: colors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

  /// Standard workflow progress block (ratio bar or spinner + label + detail).
  static Widget progressPanel(
    BuildContext context, {
    required double? ratio,
    required String label,
    required String detail,
    String idleText = '正在准备',
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxySpacing.sm,
      children: [
        if (ratio != null) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              hint(context, '进度'),
              hint(
                context,
                '${(ratio * 100).clamp(0, 100).toStringAsFixed(0)}%',
              ),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(FoxyRadius.sm),
            child: LinearProgressIndicator(value: ratio, minHeight: 8),
          ),
        ] else
          const Center(child: FoxyLoadingIndicator(size: 28, strokeWidth: 2.5)),
        if (label.isNotEmpty)
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        if (detail.isNotEmpty) hint(context, detail),
        if (ratio == null && label.isEmpty) hint(context, idleText),
      ],
    );
  }

  /// Section title aligned with [FoxyFormSection] (14px semi-bold header).
  static Widget sectionTitle(BuildContext context, String text) {
    final foreground = ShadTheme.of(context).colorScheme.foreground;
    return Semantics(
      header: true,
      child: Text(
        text,
        style: TextStyle(
          color: foreground,
          fontSize: FoxyFontSize.body,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
