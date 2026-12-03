import 'package:flutter/material.dart';
import 'package:foxy_widget/src/token/foxy_icon_size.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Context-menu toolkit, showing a ShadContextMenu at a given position.
abstract final class FoxyContextMenu {
  /// Shows a context menu at the given position
  ///
  /// [context] - BuildContext
  /// [position] - menu position (global coordinates)
  /// [items] - menu items, using ShadContextMenuItem
  static void show({
    required BuildContext context,
    required Offset position,
    required List<Widget> items,
  }) {
    final overlay = Overlay.of(context, rootOverlay: true);
    late OverlayEntry entry;
    final controller = ShadContextMenuController(isOpen: true);

    void removeEntry() {
      if (entry.mounted) {
        entry.remove();
      }
      controller.dispose();
    }

    controller.addListener(() {
      if (!controller.isOpen) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          removeEntry();
        });
      }
    });

    entry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => controller.hide(),
              onSecondaryTap: () => controller.hide(),
              child: Container(color: Colors.transparent),
            ),
          ),
          Positioned(
            left: position.dx,
            top: position.dy,
            child: ShadContextMenu(
              controller: controller,
              anchor: const ShadAnchorAuto(
                followerAnchor: Alignment.bottomRight,
                targetAnchor: Alignment.topLeft,
              ),
              items: items,
              child: const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );

    overlay.insert(entry);
  }

  /// Shows the standard record context menu (Edit, optional Copy, Delete).
  static void showRecordActions({
    required BuildContext context,
    required Offset position,
    required VoidCallback onEdit,
    VoidCallback? onCopy,
    VoidCallback? onDelete,
    bool busy = false,
    List<ShadContextMenuItem> extraItems = const [],
  }) {
    final destructive =
        ShadTheme.maybeOf(context)?.colorScheme.destructive ??
        Theme.of(context).colorScheme.error;
    show(
      context: context,
      position: position,
      items: [
        ShadContextMenuItem(
          leading: const Icon(LucideIcons.squarePen, size: FoxyIconSize.md),
          onPressed: onEdit,
          child: const Text('编辑'),
        ),
        if (onCopy != null)
          ShadContextMenuItem(
            enabled: !busy,
            leading: const Icon(LucideIcons.copy, size: FoxyIconSize.md),
            onPressed: onCopy,
            child: const Text('复制'),
          ),
        ...extraItems,
        if (onDelete != null)
          ShadContextMenuItem(
            enabled: !busy,
            leading: Icon(
              LucideIcons.trash,
              size: FoxyIconSize.md,
              color: destructive,
            ),
            onPressed: onDelete,
            child: Text('删除', style: TextStyle(color: destructive)),
          ),
      ],
    );
  }
}
