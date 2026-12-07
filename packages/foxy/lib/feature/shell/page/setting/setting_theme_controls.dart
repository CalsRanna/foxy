import 'package:flutter/material.dart';
import 'package:foxy/app/theme/foxy_theme.dart';
import 'package:foxy/app/theme/foxy_theme_mode.dart';
import 'package:foxy/app/theme/foxy_theme_preset.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
    final colors = ShadTheme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.muted,
        borderRadius: BorderRadius.circular(FoxyRadius.md),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxySpacing.xs,
        children: FoxyThemeMode.values.map((mode) {
          final selected = mode == value;
          return Semantics(
            button: true,
            selected: selected,
            label: mode.label,
            child: ShadButton.ghost(
              size: ShadButtonSize.sm,
              height: 28,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              backgroundColor: selected ? colors.card : Colors.transparent,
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
                  fontSize: FoxyFontSize.small,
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
      spacing: FoxySpacing.sm,
      runSpacing: FoxySpacing.sm,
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
    final shadTheme = ShadTheme.of(context);
    final colors = shadTheme.colorScheme;
    final preview = FoxyTheme.paletteFor(widget.preset, shadTheme.brightness);
    final previewColors = preview.colorScheme;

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
              borderRadius: BorderRadius.circular(FoxyRadius.md),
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
              spacing: FoxySpacing.sm,
              children: [
                Container(
                  height: 40,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: previewColors.background,
                    borderRadius: BorderRadius.circular(FoxyRadius.sm),
                    border: Border.all(color: previewColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 24,
                        decoration: BoxDecoration(
                          color: preview.shellBackground,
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
                          spacing: FoxySpacing.xs,
                          children: [
                            Container(
                              height: 4,
                              decoration: BoxDecoration(
                                color: previewColors.primary,
                                borderRadius: BorderRadius.circular(
                                  FoxyRadius.sm,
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
                                  FoxyRadius.sm,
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
                                FoxyRadius.sm,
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
                              spacing: FoxySpacing.xs,
                              children: [
                                Container(
                                  width: 28,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: previewColors.primary,
                                    borderRadius: BorderRadius.circular(
                                      FoxyRadius.sm,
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
                                      FoxyRadius.sm,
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
                  spacing: FoxySpacing.xs,
                  children: [
                    Expanded(
                      child: Text(
                        widget.preset.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: FoxyFontSize.small,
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
                        size: FoxyIconSize.sm,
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
