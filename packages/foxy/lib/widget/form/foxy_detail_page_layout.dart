import 'package:flutter/material.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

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

  final FoxyTab child;

  const FoxyDetailPageLayout({
    super.key,
    required this.title,
    required this.child,
    this.recordKey,
    this.recordName,
    this.isNew = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          color: colors.card,
          child: Row(
            spacing: FoxySpacing.sm,
            children: [
              FoxyHeader(title),
              if (recordKey != null)
                _RecordBadge(recordKey: recordKey!, recordName: recordName)
              else if (isNew)
                const _NewRecordBadge(),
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

class _NewRecordBadge extends StatelessWidget {
  const _NewRecordBadge();

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(FoxyRadius.sm),
      ),
      child: Text(
        '新建',
        style: TextStyle(
          color: colors.primary,
          fontSize: FoxyFontSize.small,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _RecordBadge extends StatelessWidget {
  final String recordKey;
  final String? recordName;

  const _RecordBadge({required this.recordKey, this.recordName});

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final trimmedName = recordName?.trim();
    return Flexible(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxySpacing.sm,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: colors.muted,
              borderRadius: BorderRadius.circular(FoxyRadius.sm),
            ),
            child: Text(
              recordKey,
              style: FoxyTheme.monoStyle.copyWith(
                color: colors.mutedForeground,
                fontSize: FoxyFontSize.small,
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
                  fontSize: FoxyFontSize.body,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
