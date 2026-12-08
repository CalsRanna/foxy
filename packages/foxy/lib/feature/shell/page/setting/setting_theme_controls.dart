import 'package:flutter/material.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class SettingThemeModeSelector extends StatelessWidget {
  final FoxyThemeMode value;
  final bool enabled;
  final ValueChanged<FoxyThemeMode> onChanged;

  const SettingThemeModeSelector({
    super.key,
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.muted,
        borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxyTheme.spacingXs,
        children: FoxyThemeMode.values.map((mode) {
          final selected = mode == value;
          return Semantics(
            button: true,
            selected: selected,
            label: mode.label,
            child: ShadButton.ghost(
              size: ShadButtonSize.sm,
              height: FoxyTheme.buttonSizeSm,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              backgroundColor: selected ? colors.card : FoxyTheme.transparent,
              hoverBackgroundColor: selected
                  ? colors.card
                  : colors.foreground.withValues(alpha: 0.06),
              foregroundColor: selected
                  ? colors.foreground
                  : colors.mutedForeground,
              enabled: enabled,
              onPressed: () => onChanged(mode),
              child: Text(
                mode.label,
                style: const TextStyle(
                  fontSize: FoxyTheme.fontSizeSmall,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class SettingThemePresetSelector extends StatelessWidget {
  final FoxyThemePreset value;
  final bool enabled;
  final ValueChanged<FoxyThemePreset> onChanged;

  const SettingThemePresetSelector({
    super.key,
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: FoxyTheme.spacingSm,
      runSpacing: FoxyTheme.spacingSm,
      children: FoxyThemePreset.values.map((preset) {
        return _ThemePresetCard(
          preset: preset,
          selected: preset == value,
          enabled: enabled,
          onTap: () => onChanged(preset),
        );
      }).toList(),
    );
  }
}

class _ThemePresetCard extends StatefulWidget {
  final FoxyThemePreset preset;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  const _ThemePresetCard({
    required this.preset,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  @override
  State<_ThemePresetCard> createState() => _ThemePresetCardState();
}

class _ThemePresetCardState extends State<_ThemePresetCard> {
  var _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final previewColors = FoxyTheme.colorsFor(widget.preset, theme.brightness);

    return MouseRegion(
      cursor: widget.enabled
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Semantics(
        button: true,
        selected: widget.selected,
        enabled: widget.enabled,
        label: widget.preset.label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.enabled ? widget.onTap : null,
          child: Container(
            width: 140,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: widget.selected
                  ? colors.primary.withValues(alpha: 0.08)
                  : (_hovered ? colors.accent : colors.card),
              borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
              border: Border.all(
                color: widget.selected ? colors.primary : colors.border,
              ),
              boxShadow: widget.selected
                  ? [
                      BoxShadow(
                        color: colors.primary.withValues(alpha: 0.25),
                        spreadRadius: 1,
                      ),
                    ]
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: FoxyTheme.spacingSm,
              children: [
                Container(
                  height: 40,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: previewColors.background,
                    borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
                    border: Border.all(color: previewColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 24,
                        decoration: BoxDecoration(
                          color: previewColors.shellBackground,
                          border: Border(
                            right: BorderSide(color: previewColors.border),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 7,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: FoxyTheme.spacingXs,
                          children: [
                            Container(
                              height: 4,
                              decoration: BoxDecoration(
                                color: previewColors.primary,
                                borderRadius: BorderRadius.circular(
                                  FoxyTheme.radiusSm,
                                ),
                              ),
                            ),
                            Container(
                              height: 3,
                              decoration: BoxDecoration(
                                color: previewColors.mutedForeground.withValues(
                                  alpha: 0.45,
                                ),
                                borderRadius: BorderRadius.circular(
                                  FoxyTheme.radiusSm,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Container(
                            decoration: BoxDecoration(
                              color: previewColors.card,
                              borderRadius: BorderRadius.circular(
                                FoxyTheme.radiusSm,
                              ),
                              border: Border.all(color: previewColors.border),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 5,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: FoxyTheme.spacingXs,
                              children: [
                                Container(
                                  width: 28,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: previewColors.primary,
                                    borderRadius: BorderRadius.circular(
                                      FoxyTheme.radiusSm,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 44,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: previewColors.mutedForeground
                                        .withValues(alpha: 0.35),
                                    borderRadius: BorderRadius.circular(
                                      FoxyTheme.radiusSm,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  spacing: FoxyTheme.spacingXs,
                  children: [
                    Expanded(
                      child: Text(
                        widget.preset.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: FoxyTheme.fontSizeSmall,
                          fontWeight: FontWeight.w500,
                          color: widget.selected
                              ? colors.foreground
                              : colors.mutedForeground,
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: widget.selected ? 1 : 0,
                      child: Icon(
                        LucideIcons.check,
                        size: FoxyTheme.iconSizeSm,
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
