import 'package:flutter/material.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Builds trailing header actions for [FoxyDetailPageLayout] given the current
/// detail-page context.
typedef FoxyDetailHeaderActionsBuilder = List<Widget> Function(
  BuildContext context, {
  required Object persistedKey,
  required String recordKey,
  required String? recordName,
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
  /// Fixed title-row height so loaded-only header actions cannot resize the
  /// detail header.
  static const _titleRowHeight = FoxyTheme.buttonSizeMd;

  final String title;

  /// The last saved key passed through to header actions, null for a new record.
  final Object? persistedKey;

  /// Formatted identifier of the persisted record (e.g. `#1234`), or null when
  /// creating a new record.
  final String? recordKey;

  /// Optional human-readable record title shown next to [recordKey].
  final String? recordName;

  /// Optional lightweight page-level actions pinned to the right side of the
  /// detail header (e.g. Where Used lookup or Ask Lorekeeper).
  final List<Widget> actions;

  final FoxyTab child;

  const FoxyDetailPageLayout({
    super.key,
    required this.title,
    required this.child,
    required this.persistedKey,
    required this.recordKey,
    this.recordName,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final effectiveActions = [
      if (persistedKey != null && recordKey != null)
        ...?FoxyDetailHeaderActionsScope.maybeOf(context)?.call(
          context,
          persistedKey: persistedKey!,
          recordKey: recordKey!,
          recordName: recordName,
        ),
      ...actions,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(
            FoxyTheme.spacingLg,
            FoxyTheme.spacingLg,
            FoxyTheme.spacingLg,
            FoxyTheme.spacingXs,
          ),
          color: colors.card,
          child: SizedBox(
            height: _titleRowHeight,
            child: Row(
              spacing: FoxyTheme.spacingSm,
              children: [
                Expanded(
                  child: Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      FoxyHeader(title),
                      if (persistedKey == null)
                        const _FoxyNewRecordBadge()
                      else if (recordKey != null)
                        _FoxyRecordBadge(
                          recordKey: recordKey!,
                          recordName: recordName,
                        ),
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
        ),
        Expanded(
          child: FoxyTabStyle(
            barBackgroundColor: colors.card,
            // 4px bar inset + 12px tab item padding aligns the first tab text
            // cleanly with the 16px page header above.
            barPadding: const EdgeInsets.symmetric(
              horizontal: FoxyTheme.spacingXs,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: FoxyTheme.spacingLg,
            ),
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
    return FoxyBadge.tinted(
      FoxyUiLabels.of(context).newRecord,
      color: colors.primary,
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
          FoxyBadge.neutral(recordKey, foregroundColor: colors.mutedForeground),
          if (trimmedName != null && trimmedName.isNotEmpty)
            Flexible(
              child: Text(
                trimmedName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colors.mutedForeground,
                  fontSize: FoxyTheme.fontSizeBody,
                  fontWeight: FoxyTheme.fontWeightMedium,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
