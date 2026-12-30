import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Central registry of keyboard shortcuts shared across shortcut bindings,
/// the dashboard shortcut guide, and the agent feature-discovery tool.
enum FoxyShortcut {
  quickJump(
    label: FoxyMetadataMessages.shortcutQuickJumpLabel,
    key: LogicalKeyboardKey.keyK,
    keyLabel: 'K',
    includeRepeats: false,
    showInGuide: true,
  ),
  toggleSidebar(
    label: FoxyMetadataMessages.shortcutToggleSidebarLabel,
    key: LogicalKeyboardKey.keyB,
    keyLabel: 'B',
    includeRepeats: false,
    showInGuide: true,
  ),
  saveForm(
    label: FoxyMetadataMessages.shortcutSaveFormLabel,
    key: LogicalKeyboardKey.keyS,
    keyLabel: 'S',
    includeRepeats: false,
    showInGuide: true,
  ),
  whereUsed(
    label: FoxyMetadataMessages.shortcutWhereUsedLabel,
    key: LogicalKeyboardKey.keyU,
    keyLabel: 'U',
    includeRepeats: false,
    showInGuide: true,
  ),
  askAgent(
    label: FoxyMetadataMessages.shortcutAskAgentLabel,
    key: LogicalKeyboardKey.keyL,
    keyLabel: 'L',
    includeRepeats: false,
    showInGuide: true,
  ),
  combinedExport(
    label: FoxyMetadataMessages.shortcutCombinedExportLabel,
    key: LogicalKeyboardKey.keyE,
    keyLabel: 'E',
    shift: true,
    includeRepeats: false,
    showInGuide: true,
  ),
  openSettings(
    label: FoxyMetadataMessages.shortcutOpenSettingsLabel,
    key: LogicalKeyboardKey.comma,
    keyLabel: ',',
    includeRepeats: false,
    showInGuide: true,
  ),
  newAgentSession(
    label: FoxyMetadataMessages.shortcutNewAgentSessionLabel,
    key: LogicalKeyboardKey.keyN,
    keyLabel: 'N',
    includeRepeats: false,
  ),
  exitApp(
    label: FoxyMetadataMessages.shortcutExitAppLabel,
    key: LogicalKeyboardKey.keyQ,
    keyLabel: 'Q',
    includeRepeats: false,
  );

  final FoxyMessage label;
  final LogicalKeyboardKey key;
  final String keyLabel;
  final bool shift;
  final bool includeRepeats;
  final bool showInGuide;

  const FoxyShortcut({
    required this.label,
    required this.key,
    required this.keyLabel,
    this.shift = false,
    this.includeRepeats = true,
    this.showInGuide = false,
  });

  SingleActivator activator({required bool isMac}) => SingleActivator(
    key,
    control: !isMac,
    meta: isMac,
    shift: shift,
    includeRepeats: includeRepeats,
  );

  String displayLabel({required bool isMac}) {
    if (isMac) {
      return shift ? '⌘⇧$keyLabel' : '⌘$keyLabel';
    }
    return shift ? 'Ctrl+Shift+$keyLabel' : 'Ctrl+$keyLabel';
  }
}
