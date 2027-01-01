import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Central registry of keyboard shortcuts shared across shortcut bindings,
/// the dashboard shortcut guide, and the agent feature-discovery tool.
enum FoxyShortcut {
  quickJump(
    label: FoxyMetadataAppMessages.shortcutQuickJumpLabel,
    key: LogicalKeyboardKey.keyK,
    keyLabel: 'K',
    includeRepeats: false,
    showInGuide: true,
  ),
  toggleSidebar(
    label: FoxyMetadataAppMessages.shortcutToggleSidebarLabel,
    key: LogicalKeyboardKey.keyB,
    keyLabel: 'B',
    includeRepeats: false,
    showInGuide: true,
  ),
  filterList(
    label: FoxyMetadataAppMessages.shortcutFilterListLabel,
    key: LogicalKeyboardKey.keyF,
    keyLabel: 'F',
    includeRepeats: false,
    showInGuide: true,
  ),
  saveForm(
    label: FoxyMetadataAppMessages.shortcutSaveFormLabel,
    key: LogicalKeyboardKey.keyS,
    keyLabel: 'S',
    includeRepeats: false,
    showInGuide: true,
  ),
  whereUsed(
    label: FoxyMetadataAppMessages.shortcutWhereUsedLabel,
    key: LogicalKeyboardKey.keyU,
    keyLabel: 'U',
    includeRepeats: false,
    showInGuide: true,
  ),
  askAgent(
    label: FoxyMetadataAppMessages.shortcutAskAgentLabel,
    key: LogicalKeyboardKey.keyL,
    keyLabel: 'L',
    includeRepeats: false,
    showInGuide: true,
  ),
  combinedExport(
    label: FoxyMetadataAppMessages.shortcutCombinedExportLabel,
    key: LogicalKeyboardKey.keyE,
    keyLabel: 'E',
    shift: true,
    includeRepeats: false,
    showInGuide: true,
  ),
  openSettings(
    label: FoxyMetadataAppMessages.shortcutOpenSettingsLabel,
    key: LogicalKeyboardKey.comma,
    keyLabel: ',',
    includeRepeats: false,
    showInGuide: true,
  ),
  newAgentSession(
    label: FoxyMetadataAppMessages.shortcutNewAgentSessionLabel,
    key: LogicalKeyboardKey.keyN,
    keyLabel: 'N',
    includeRepeats: false,
  ),
  exitApp(
    label: FoxyMetadataAppMessages.shortcutExitAppLabel,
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
