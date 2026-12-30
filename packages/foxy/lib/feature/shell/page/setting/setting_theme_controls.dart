import 'package:flutter/material.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

FoxyMessage _modeLabel(FoxyThemeMode mode) => switch (mode) {
  FoxyThemeMode.system => FoxyConstMessages.uiDefaultsThemeModeSystem,
  FoxyThemeMode.light => FoxyConstMessages.uiDefaultsThemeModeLight,
  FoxyThemeMode.dark => FoxyConstMessages.uiDefaultsThemeModeDark,
};

FoxyMessage _presetLabel(FoxyThemePreset preset) => switch (preset) {
  FoxyThemePreset.foxy => FoxyConstMessages.uiDefaultsThemePresetFoxy,
  FoxyThemePreset.stormwind => FoxyConstMessages.uiDefaultsThemePresetStormwind,
  FoxyThemePreset.orgrimmar => FoxyConstMessages.uiDefaultsThemePresetOrgrimmar,
  FoxyThemePreset.emerald => FoxyConstMessages.uiDefaultsThemePresetEmerald,
  FoxyThemePreset.dalaran => FoxyConstMessages.uiDefaultsThemePresetDalaran,
};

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
    return FoxySegmentedControl<FoxyThemeMode>(
      value: value,
      enabled: enabled,
      options: FoxyThemeMode.values
          .map(
            (mode) => FoxySegmentedOption(
              value: mode,
              label: context.t.resolve(_modeLabel(mode)),
            ),
          )
          .toList(),
      onChanged: onChanged,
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
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final previewColors = FoxyTheme.colorsFor(widget.preset, theme.brightness);
    final showFocusRing = widget.enabled && _focused;

    return Opacity(
      opacity: widget.enabled ? 1 : FoxyTheme.alphaMuted,
      child: FocusableActionDetector(
        enabled: widget.enabled,
        mouseCursor: widget.enabled
            ? SystemMouseCursors.click
            : SystemMouseCursors.forbidden,
        onShowFocusHighlight: (focused) {
          if (_focused != focused) setState(() => _focused = focused);
        },
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              if (widget.enabled) widget.onTap();
              return null;
            },
          ),
        },
        child: MouseRegion(
          cursor: widget.enabled
              ? SystemMouseCursors.click
              : SystemMouseCursors.forbidden,
          onEnter: (_) {
            if (widget.enabled && !_hovered) setState(() => _hovered = true);
          },
          onExit: (_) {
            if (_hovered) setState(() => _hovered = false);
          },
          child: Semantics(
            button: true,
            selected: widget.selected,
            enabled: widget.enabled,
            label: context.t.resolve(_presetLabel(widget.preset)),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.enabled ? widget.onTap : null,
              child: Container(
                width: 140,
                padding: const EdgeInsets.all(FoxyTheme.spacingMd),
                decoration: BoxDecoration(
                  color: widget.selected
                      ? colors.primary.withValues(alpha: FoxyTheme.alphaSubtle)
                      : (widget.enabled && (_hovered || _focused)
                            ? colors.accent
                            : colors.card),
                  borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
                  border: Border.all(
                    color: widget.selected ? colors.primary : colors.border,
                  ),
                  boxShadow: widget.selected
                      ? [
                          BoxShadow(
                            color: colors.primary.withValues(
                              alpha: FoxyTheme.alphaMuted,
                            ),
                            spreadRadius: 1,
                          ),
                        ]
                      : null,
                ),
                foregroundDecoration: showFocusRing
                    ? BoxDecoration(
                        borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
                        border: Border.all(
                          color: colors.ring.withValues(
                            alpha: FoxyTheme.alphaStrong,
                          ),
                        ),
                      )
                    : null,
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
                              horizontal: FoxyTheme.spacingXs,
                              vertical: FoxyTheme.spacingSm,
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
                                    color: previewColors.mutedForeground
                                        .withValues(
                                          alpha: FoxyTheme.alphaMuted,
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
                              padding: const EdgeInsets.all(
                                FoxyTheme.spacingXs,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: previewColors.card,
                                  borderRadius: BorderRadius.circular(
                                    FoxyTheme.radiusSm,
                                  ),
                                  border: Border.all(
                                    color: previewColors.border,
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: FoxyTheme.spacingSm,
                                  vertical: FoxyTheme.spacingXs,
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
                                            .withValues(
                                              alpha: FoxyTheme.alphaMuted,
                                            ),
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
                            context.t.resolve(_presetLabel(widget.preset)),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: FoxyTheme.fontSizeSmall,
                              fontWeight: FoxyTheme.fontWeightMedium,
                              color: widget.selected
                                  ? colors.foreground
                                  : colors.mutedForeground,
                            ),
                          ),
                        ),
                        Opacity(
                          opacity: widget.selected ? 1 : 0,
                          child: Icon(
                            HugeIcons.strokeRoundedTick01,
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
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant _ThemePresetCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.enabled && (_hovered || _focused)) {
      _hovered = false;
      _focused = false;
    }
  }
}
