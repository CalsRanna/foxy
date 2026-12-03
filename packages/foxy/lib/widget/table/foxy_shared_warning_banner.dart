import 'package:flutter/material.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Subtle warning strip shown above a sub-tab table when the edited rows are
/// shared by multiple parent entities (e.g. shared `lootid` or cross-race/class
/// bitmasks).
class FoxySharedWarningBanner extends StatelessWidget {
  final String message;

  const FoxySharedWarningBanner({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colors.muted.withValues(alpha: 0.6),
        border: Border.all(color: colors.border),
        borderRadius: BorderRadius.circular(FoxyRadius.md),
      ),
      child: Row(
        spacing: FoxySpacing.sm,
        children: [
          Icon(
            LucideIcons.triangleAlert,
            size: FoxyIconSize.md,
            color: colors.primary,
          ),
          Expanded(
            child: Text(
              message,
              style: ShadTheme.of(context).textTheme.small
                  .copyWith(color: colors.foreground),
            ),
          ),
        ],
      ),
    );
  }

  /// Returns true when a race/class bitmask covers all entries (`0`) or more
  /// than one single bit (`mask & (mask - 1) != 0`).
  static bool isSharedBitmask(int mask) =>
      mask == 0 || (mask & (mask - 1)) != 0;

  static String sharedLootMessage({
    required int lootId,
    required int ownerCount,
    required String lootLabel,
    required String ownerLabel,
  }) {
    return '当前$lootLabel模板 #$lootId 正被 $ownerCount 个$ownerLabel共享，'
        '修改将同时影响所有引用该模板的$ownerLabel。';
  }
}
