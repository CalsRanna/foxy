import 'package:flutter/material.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Builds trailing header actions for [FoxyDetailPageLayout] given the current
/// detail-page context.
typedef FoxyDetailHeaderActionsBuilder = List<Widget> Function(
  BuildContext context, {
  required String title,
  required String? recordKey,
  required String? recordName,
  required bool isNew,
});

/// Ambient scope supplying default page-level header actions (such as Where
/// Used or Ask Lorekeeper) to all descendant [FoxyDetailPageLayout] instances.
class FoxyDetailHeaderActionsScope extends InheritedWidget {
  final FoxyDetailHeaderActionsBuilder builder;

  const FoxyDetailHeaderActionsScope({
    super.key,
    required this.builder,
    required super.child,
  });

  @override
  bool updateShouldNotify(FoxyDetailHeaderActionsScope oldWidget) =>
      builder != oldWidget.builder;

  static FoxyDetailHeaderActionsBuilder? maybeOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<FoxyDetailHeaderActionsScope>()
          ?.builder;
}

/// Shared detail-page shell: pinned record header (title + record context
/// badge) above a bounded tab/content viewport so headers and tabs never
/// scroll out of view.
///
/// Form-level Save/Cancel actions live inside each form tab's
/// [FoxyDetailFormScope] rather than here, keeping page-level chrome distinct
/// from per-tab actions (form tabs vs. sub-table tabs).
class FoxyDetailPageLayout extends StatelessWidget {
  final String title;

  /// Formatted identifier of the persisted record (e.g. `#1234`), or null when
  /// creating a new record.
  final String? recordKey;

  /// Optional human-readable record title shown next to [recordKey].
  final String? recordName;

  /// Whether the page is currently creating a brand-new record.
  final bool isNew;

  /// Optional lightweight page-level actions pinned to the right side of the
  /// detail header (e.g. Where Used lookup or Ask Lorekeeper).
  final List<Widget> actions;

  final FoxyTab child;

  const FoxyDetailPageLayout({
    super.key,
    required this.title,
    required this.child,
    this.recordKey,
    this.recordName,
    this.isNew = false,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final ambientActions =
        FoxyDetailHeaderActionsScope.maybeOf(context)?.call(
          context,
          title: title,
          recordKey: recordKey,
          recordName: recordName,
          isNew: isNew,
        ) ??
        const <Widget>[];
    final effectiveActions = [...ambientActions, ...actions];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          color: colors.card,
          child: Row(
            spacing: FoxyTheme.spacingSm,
            children: [
              Expanded(
                child: Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    FoxyHeader(title),
                    if (recordKey != null)
                      _FoxyRecordBadge(
                        recordKey: recordKey!,
                        recordName: recordName,
                      )
                    else if (isNew)
                      const _FoxyNewRecordBadge(),
                  ],
                ),
              ),
              if (effectiveActions.isNotEmpty)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: FoxyTheme.spacingSm,
                  children: effectiveActions,
                ),
            ],
          ),
        ),
        Expanded(
          child: FoxyTabStyle(
            barBackgroundColor: colors.card,
            barPadding: const EdgeInsets.symmetric(horizontal: 16),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            child: child,
          ),
        ),
      ],
    );
  }
}

class _FoxyNewRecordBadge extends StatelessWidget {
  const _FoxyNewRecordBadge();

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
      ),
      child: Text(
        '新建',
        style: TextStyle(
          color: colors.primary,
          fontSize: FoxyTheme.fontSizeSmall,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _FoxyRecordBadge extends StatelessWidget {
  final String recordKey;
  final String? recordName;

  const _FoxyRecordBadge({required this.recordKey, this.recordName});

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final trimmedName = recordName?.trim();
    return Flexible(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxyTheme.spacingSm,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: colors.muted,
              borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
            ),
            child: Text(
              recordKey,
              style: TextStyle(
                color: colors.mutedForeground,
                fontSize: FoxyTheme.fontSizeSmall,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (trimmedName != null && trimmedName.isNotEmpty)
            Flexible(
              child: Text(
                trimmedName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colors.mutedForeground,
                  fontSize: FoxyTheme.fontSizeBody,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
