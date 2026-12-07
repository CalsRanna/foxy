import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/app/theme/foxy_theme.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AgentComposer extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool running;
  final bool configured;
  final bool ready;
  final String? modelName;
  final VoidCallback onSend;
  final VoidCallback onStop;
  final VoidCallback onConfigure;

  const AgentComposer({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.running,
    required this.configured,
    required this.ready,
    this.modelName,
    required this.onSend,
    required this.onStop,
    required this.onConfigure,
  });

  @override
  State<AgentComposer> createState() => _AgentComposerState();
}

class _AgentComposerState extends State<AgentComposer> {
  var _hovered = false;

  bool get _canSend =>
      widget.configured &&
      widget.ready &&
      !widget.running &&
      widget.controller.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final inputStyle = theme.textTheme.p.copyWith(
      fontSize: FoxyFontSize.body,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: colors.foreground,
    );
    final hintText = widget.running
        ? '正在生成回复，完成后可继续提问'
        : widget.configured
        ? '向博学者提问，如查询生物、物品、法术、任务或 Foxy 用法'
        : '先在设置中配置 AI 模型，即可向博学者提问';
    final hintAlpha = widget.running
        ? (isDark ? 0.48 : 0.54)
        : (isDark ? 0.58 : 0.64);
    final input = Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) => _handleKey(event),
      child: TextField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        readOnly: widget.running,
        minLines: 2,
        maxLines: 7,
        keyboardType: TextInputType.multiline,
        textInputAction: TextInputAction.newline,
        style: inputStyle,
        decoration: InputDecoration.collapsed(
          hintText: hintText,
          hintStyle: inputStyle.copyWith(
            color: colors.mutedForeground.withValues(alpha: hintAlpha),
          ),
        ).copyWith(hintMaxLines: 2),
      ),
    );

    return MouseRegion(
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: ListenableBuilder(
        listenable: Listenable.merge([widget.focusNode, widget.controller]),
        child: input,
        builder: (context, child) {
          final focused = widget.focusNode.hasFocus;
          final borderColor = focused
              ? colors.primary.withValues(alpha: isDark ? 0.72 : 0.65)
              : _hovered
              ? colors.mutedForeground.withValues(alpha: isDark ? 0.42 : 0.35)
              : colors.border;
          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: widget.running ? null : widget.focusNode.requestFocus,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeOut,
              margin: const EdgeInsetsDirectional.only(top: 8, bottom: 20),
              decoration: BoxDecoration(
                color: colors.card,
                border: Border.all(color: borderColor),
                // Floating composer card uses a softer 12px radius so inner 8px
                // action controls sit concentrically inside it.
                // ignore: foxy_lint/use_foxy_radius
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  if (focused)
                    BoxShadow(
                      color: colors.primary.withValues(
                        alpha: isDark ? 0.22 : 0.14,
                      ),
                      blurRadius: 0,
                      spreadRadius: 3,
                    )
                  else
                    BoxShadow(
                      color: FoxyTheme.cardShadowColorOf(context),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  BoxShadow(
                    color: FoxyTheme.hoverShadowColorOf(context),
                    blurRadius: focused ? 16 : 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                    child: child!,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 10, 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: FoxySpacing.sm,
                      children: [
                        Expanded(child: _buildFooterMeta(theme, isDark)),
                        _buildActionButton(colors),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActionButton(ShadColorScheme colors) {
    if (!widget.configured && !widget.running) {
      return ShadButton.outline(
        size: ShadButtonSize.sm,
        onPressed: widget.onConfigure,
        leading: const Icon(LucideIcons.settings, size: FoxyIconSize.sm),
        child: const Text('前往设置'),
      );
    }

    final tooltip = widget.running ? '停止' : '发送（Enter）';
    final backgroundColor = widget.running
        ? colors.foreground
        : _canSend
        ? null
        : colors.muted;
    final hoverBackgroundColor = widget.running
        ? colors.foreground.withValues(alpha: 0.88)
        : null;
    final foregroundColor = widget.running
        ? colors.background
        : _canSend
        ? null
        : colors.mutedForeground;

    return ShadTooltip(
      builder: (_) => Text(tooltip),
      child: ShadButton(
        width: 32,
        height: 32,
        padding: EdgeInsets.zero,
        backgroundColor: backgroundColor,
        hoverBackgroundColor: hoverBackgroundColor,
        foregroundColor: foregroundColor,
        enabled: widget.running || _canSend,
        onPressed: widget.running ? widget.onStop : widget.onSend,
        child: Icon(
          widget.running ? LucideIcons.square : LucideIcons.arrowUp,
          size: FoxyIconSize.md,
          semanticLabel: tooltip,
        ),
      ),
    );
  }

  Widget _buildFooterMeta(ShadThemeData theme, bool isDark) {
    final colors = theme.colorScheme;
    final modelName = widget.modelName?.trim();
    final hasModel = modelName != null && modelName.isNotEmpty;
    final hint = !widget.configured && !widget.running
        ? '尚未配置模型服务商'
        : widget.running
        ? '点击右侧按钮可随时停止'
        : 'Enter 发送 · Shift+Enter 换行';

    return Row(
      spacing: FoxySpacing.sm,
      children: [
        if (hasModel)
          Flexible(
            flex: 0,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 220),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: colors.muted.withValues(alpha: isDark ? 0.72 : 0.85),
                  border: Border.all(
                    color: colors.border.withValues(alpha: 0.75),
                  ),
                  borderRadius: BorderRadius.circular(FoxyRadius.sm),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: FoxySpacing.xs,
                  children: [
                    Icon(
                      LucideIcons.sparkles,
                      size: FoxyIconSize.sm,
                      color: colors.mutedForeground,
                    ),
                    Flexible(
                      child: Text(
                        modelName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.muted.copyWith(
                          fontSize: FoxyFontSize.small,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        Expanded(
          child: Text(
            hint,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.muted.copyWith(
              fontSize: FoxyFontSize.small,
              color: colors.mutedForeground.withValues(alpha: 0.75),
            ),
          ),
        ),
      ],
    );
  }

  KeyEventResult _handleKey(KeyEvent event) {
    final key = event.logicalKey;
    final keyboard = HardwareKeyboard.instance;
    if (widget.running ||
        event is! KeyDownEvent ||
        (key != LogicalKeyboardKey.enter &&
            key != LogicalKeyboardKey.numpadEnter) ||
        keyboard.isControlPressed ||
        keyboard.isAltPressed ||
        keyboard.isMetaPressed) {
      return KeyEventResult.ignored;
    }

    final value = widget.controller.value;
    if (value.isComposingRangeValid && !value.composing.isCollapsed) {
      return KeyEventResult.ignored;
    }
    if (keyboard.isShiftPressed) {
      final start = value.selection.isValid
          ? value.selection.start
          : value.text.length;
      final end = value.selection.isValid ? value.selection.end : start;
      widget.controller.value = TextEditingValue(
        text: value.text.replaceRange(start, end, '\n'),
        selection: TextSelection.collapsed(offset: start + 1),
      );
    } else if (_canSend) {
      widget.onSend();
    }
    return KeyEventResult.handled;
  }

  void _setHovered(bool value) {
    if (_hovered == value) return;
    setState(() => _hovered = value);
  }
}
