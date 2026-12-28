import 'package:flutter/material.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Standard shell for all business dialogs in Foxy.
///
/// Enforces consistent header pinning, sizing tiers ([DialogSize]), and
/// right-aligned footer actions.
class FoxyDialog extends StatelessWidget {
  final String title;
  final Widget? titleTrailing;
  final String? description;
  final DialogSize size;
  final bool scrollable;
  final bool dismissible;
  final List<Widget> actions;
  final Widget child;

  const FoxyDialog({
    super.key,
    required this.title,
    this.titleTrailing,
    this.description,
    this.size = DialogSize.large,
    this.scrollable = true,
    this.dismissible = true,
    this.actions = const [],
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    // The barrier also controls Escape. Keep it out of PopScope so footer
    // actions can still call maybePop when the barrier is locked.
    final showCloseIcon =
        dismissible && (ModalRoute.of(context)?.barrierDismissible ?? true);
    final titleWidget = titleTrailing == null
        ? Text(title, maxLines: 2, overflow: TextOverflow.ellipsis)
        : Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: FoxyTheme.spacingMd,
            runSpacing: FoxyTheme.spacingSm,
            children: [
              Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
              DefaultTextStyle.merge(
                style: const TextStyle(
                  fontSize: FoxyTheme.fontSizeBody,
                  fontWeight: FoxyTheme.fontWeightRegular,
                ),
                child: titleTrailing!,
              ),
            ],
          );
    // FoxyDialog is the sanctioned app wrapper around ShadDialog.
    // ignore: foxy_lint/no_bare_shad_dialog
    final dialog = ShadDialog(
      title: titleWidget,
      description: description != null ? Text(description!) : null,
      titlePinned: true,
      descriptionPinned: true,
      scrollable: scrollable,
      closeIcon: showCloseIcon ? null : const SizedBox.shrink(),
      closeIconData: HugeIcons.strokeRoundedCancel01,
      constraints: DialogUtil.constraints(context, size: size),
      actionsAxis: Axis.horizontal,
      actionsMainAxisSize: MainAxisSize.max,
      expandActionsWhenTiny: false,
      actions: actions,
      child: child,
    );
    return PopScope(canPop: dismissible, child: dialog);
  }

  /// Standard body paragraph with uniform line height.
  static Widget body(String text) {
    return Text(text, style: const TextStyle(height: FoxyTheme.lineHeightBody));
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
    final actionGroup = Builder(
      builder: (context) => Wrap(
        runSpacing: FoxyTheme.spacingXs,
        spacing: FoxyTheme.spacingSm,
        children: [
          FoxyButton(onPressed: onSearch, child: Text(context.t.common.search)),
          FoxyButton.ghost(
            onPressed: onReset,
            child: Text(context.t.common.reset),
          ),
        ],
      ),
    );
    return Row(
      spacing: FoxyTheme.spacingSm,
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
        final colors = FoxyTheme.colorsOf(context);
        return ShadInput(
          controller: controller,
          autofocus: autofocus,
          placeholder: Text(placeholder),
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => onSubmitted(),
          trailing: value.text.isEmpty
              ? null
              : FoxyIconButton.ghost(
                  icon: HugeIcons.strokeRoundedCancel01,
                  size: FoxyIconButtonSize.xs,
                  semanticLabel: context.t.common.clear,
                  foregroundColor: colors.mutedForeground,
                  onPressed: controller.clear,
                ),
        );
      },
    );
  }

  /// Secondary hint text inside dialog content (not for dialog descriptions).
  static Widget hint(BuildContext context, String text) {
    final colors = FoxyTheme.colorsOf(context);
    return Text(
      text,
      style: TextStyle(
        color: colors.mutedForeground,
        fontSize: FoxyTheme.fontSizeSmall,
      ),
    );
  }

  /// Standard loading placeholder locked to [DialogContentHeight.small].
  static Widget loadingPanel(
    BuildContext context, {
    String? label,
    String? detail,
  }) {
    return SizedBox(
      height: DialogContentHeight.small,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: FoxyTheme.spacingSm,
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
  /// Interactive tables/lists use [FoxyColorScheme.card]; read-only previews
  /// (e.g. SQL output, release notes) set [readOnly] to use a muted tint.
  static Widget panel(
    BuildContext context, {
    required Widget child,
    bool readOnly = false,
    double? height,
    EdgeInsetsGeometry? padding,
  }) {
    final colors = FoxyTheme.colorsOf(context);
    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: readOnly
            ? colors.muted.withValues(alpha: FoxyTheme.alphaMuted)
            : colors.card,
        borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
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
    String? idleText,
  }) {
    final effectiveRatio = ratio != null && ratio.isFinite
        ? ratio.clamp(0.0, 1.0)
        : null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingSm,
      children: [
        if (effectiveRatio != null)
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: effectiveRatio),
            duration: FoxyTheme.motionDuration(context, FoxyTheme.motionNormal),
            curve: FoxyTheme.motionCurve,
            builder: (context, value, _) => Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: FoxyTheme.spacingSm,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    hint(context, context.t.shared.dialog.progress),
                    hint(context, '${(value * 100).toStringAsFixed(0)}%'),
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
                  child: LinearProgressIndicator(value: value, minHeight: 8),
                ),
              ],
            ),
          )
        else
          const Center(child: FoxyLoadingIndicator(size: 28)),
        if (label.isNotEmpty)
          Text(
            label,
            style: const TextStyle(fontWeight: FoxyTheme.fontWeightMedium),
          ),
        if (detail.isNotEmpty) hint(context, detail),
        if (effectiveRatio == null && label.isEmpty)
          hint(context, idleText ?? context.t.common.preparing),
      ],
    );
  }

  /// Section title aligned with [FoxyFormSection] (14px semi-bold header).
  static Widget sectionTitle(BuildContext context, String text) {
    final foreground = FoxyTheme.colorsOf(context).foreground;
    return Semantics(
      header: true,
      child: Text(
        text,
        style: TextStyle(
          color: foreground,
          fontSize: FoxyTheme.fontSizeBody,
          fontWeight: FoxyTheme.fontWeightSemibold,
        ),
      ),
    );
  }

  /// Embedded table header bar aligned with [FoxyDataTable] (12px semi-bold
  /// muted text, `12x8` padding, muted header surface, bottom border).
  static Widget tableHeader(BuildContext context, {required Widget child}) {
    final colors = FoxyTheme.colorsOf(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingMd,
        vertical: FoxyTheme.spacingSm,
      ),
      decoration: BoxDecoration(
        color: colors.muted.withValues(alpha: FoxyTheme.alphaStrong),
        border: Border(bottom: BorderSide(color: colors.border)),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(
          color: colors.mutedForeground,
          fontSize: FoxyTheme.fontSizeSmall,
          fontWeight: FoxyTheme.fontWeightSemibold,
        ),
        child: child,
      ),
    );
  }
}
