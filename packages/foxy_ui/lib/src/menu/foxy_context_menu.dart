import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy_ui/src/foxy_ui_defaults.dart';
import 'package:foxy_ui/src/foxy_ui_labels.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Context-menu toolkit, showing a ShadContextMenu at a given position.
abstract final class FoxyContextMenu {
  static VoidCallback? _activeDismiss;

  /// Closes any currently visible context menu overlay.
  static void dismiss() {
    _activeDismiss?.call();
  }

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
    dismiss();
    final overlay = Overlay.of(context, rootOverlay: true);
    late OverlayEntry entry;
    final controller = ShadContextMenuController(isOpen: true);
    var cleanedUp = false;

    void removeEntry() {
      if (cleanedUp) return;
      cleanedUp = true;
      if (identical(_activeDismiss, removeEntry)) {
        _activeDismiss = null;
      }
      if (entry.mounted) {
        entry.remove();
      }
      controller.dispose();
    }

    _activeDismiss = removeEntry;

    controller.addListener(() {
      if (!controller.isOpen) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          removeEntry();
        });
      }
    });

    entry = OverlayEntry(
      builder: (context) => FocusScope(
        autofocus: true,
        onKeyEvent: (_, event) {
          if (event is KeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.escape) {
            controller.hide();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: () => controller.hide(),
                onSecondaryTap: () => controller.hide(),
                child: Container(color: FoxyTheme.transparent),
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
    final destructive = FoxyTheme.colorsOf(context).destructive;
    show(
      context: context,
      position: position,
      items: [
        ShadContextMenuItem(
          enabled: !busy,
          leading: const Icon(
            HugeIcons.strokeRoundedSquarePen,
            size: FoxyTheme.iconSizeMd,
          ),
          onPressed: onEdit,
          child: Text(
            FoxyUiLabels.maybeOf(context)?.edit ?? FoxyUiDefaults.commonEdit,
          ),
        ),
        if (onCopy != null)
          ShadContextMenuItem(
            enabled: !busy,
            leading: const Icon(
              HugeIcons.strokeRoundedCopy01,
              size: FoxyTheme.iconSizeMd,
            ),
            onPressed: onCopy,
            child: Text(
              FoxyUiLabels.maybeOf(context)?.copy ?? FoxyUiDefaults.commonCopy,
            ),
          ),
        ...extraItems,
        if (onDelete != null)
          ShadContextMenuItem(
            enabled: !busy,
            leading: Icon(
              HugeIcons.strokeRoundedDelete02,
              size: FoxyTheme.iconSizeMd,
              color: destructive,
            ),
            onPressed: onDelete,
            child: Text(
              FoxyUiLabels.maybeOf(context)?.delete ??
                  FoxyUiDefaults.commonDelete,
              style: TextStyle(color: destructive),
            ),
          ),
      ],
    );
  }
}
