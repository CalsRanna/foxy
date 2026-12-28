import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:foxy_core/foxy_core.dart';

/// Central registry of keyboard shortcuts shared across shortcut bindings,
/// the dashboard shortcut guide, and the agent feature-discovery tool.
enum FoxyShortcut {
  quickJump(
    label: FoxyDefaults.metadataShortcutQuickJumpLabel,
    key: LogicalKeyboardKey.keyK,
    keyLabel: 'K',
    includeRepeats: false,
    showInGuide: true,
  ),
  toggleSidebar(
    label: FoxyDefaults.metadataShortcutToggleSidebarLabel,
    key: LogicalKeyboardKey.keyB,
    keyLabel: 'B',
    includeRepeats: false,
    showInGuide: true,
  ),
  saveForm(
    label: FoxyDefaults.metadataShortcutSaveFormLabel,
    key: LogicalKeyboardKey.keyS,
    keyLabel: 'S',
    includeRepeats: false,
    showInGuide: true,
  ),
  whereUsed(
    label: FoxyDefaults.metadataShortcutWhereUsedLabel,
    key: LogicalKeyboardKey.keyU,
    keyLabel: 'U',
    includeRepeats: false,
    showInGuide: true,
  ),
  askAgent(
    label: FoxyDefaults.metadataShortcutAskAgentLabel,
    key: LogicalKeyboardKey.keyL,
    keyLabel: 'L',
    includeRepeats: false,
    showInGuide: true,
  ),
  combinedExport(
    label: FoxyDefaults.metadataShortcutCombinedExportLabel,
    key: LogicalKeyboardKey.keyE,
    keyLabel: 'E',
    shift: true,
    includeRepeats: false,
    showInGuide: true,
  ),
  openSettings(
    label: FoxyDefaults.metadataShortcutOpenSettingsLabel,
    key: LogicalKeyboardKey.comma,
    keyLabel: ',',
    includeRepeats: false,
    showInGuide: true,
  ),
  newAgentSession(
    label: FoxyDefaults.metadataShortcutNewAgentSessionLabel,
    key: LogicalKeyboardKey.keyN,
    keyLabel: 'N',
    includeRepeats: false,
  ),
  exitApp(
    label: FoxyDefaults.metadataShortcutExitAppLabel,
    key: LogicalKeyboardKey.keyQ,
    keyLabel: 'Q',
    includeRepeats: false,
  );

  final String label;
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
