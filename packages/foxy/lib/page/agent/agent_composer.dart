import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AgentComposer extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool running;
  final bool configured;
  final bool ready;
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
    required this.onSend,
    required this.onStop,
    required this.onConfigure,
  });

  @override
  State<AgentComposer> createState() => _AgentComposerState();
}

class _AgentComposerState extends State<AgentComposer> {
  bool get _canSend =>
      widget.configured &&
      widget.ready &&
      !widget.running &&
      widget.controller.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final input = Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) => _handleKey(event),
      child: TextField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        readOnly: widget.running,
        minLines: 1,
        maxLines: 6,
        keyboardType: TextInputType.multiline,
        textInputAction: TextInputAction.newline,
        style: TextStyle(fontSize: FoxyFontSize.body, color: colors.foreground),
        decoration: InputDecoration.collapsed(
          hintText: '输入你的问题',
          hintStyle: theme.textTheme.muted.copyWith(
            fontSize: FoxyFontSize.body,
          ),
        ),
      ),
    );

    return ListenableBuilder(
      listenable: Listenable.merge([widget.focusNode, widget.controller]),
      child: input,
      builder: (context, child) => AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsetsDirectional.only(bottom: 16),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: colors.card,
          border: Border.all(
            color: widget.focusNode.hasFocus ? colors.primary : colors.border,
          ),
          borderRadius: BorderRadius.circular(FoxyRadius.md),
          boxShadow: [
            BoxShadow(
              color: FoxyTheme.cardShadowColorOf(context),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: FoxySpacing.sm,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: child!,
              ),
            ),
            if (widget.configured || widget.running)
              ShadTooltip(
                builder: (_) => Text(widget.running ? '停止' : '发送（Enter）'),
                child: ShadButton(
                  width: 34,
                  height: 34,
                  padding: EdgeInsets.zero,
                  enabled: widget.running || _canSend,
                  onPressed: widget.running ? widget.onStop : widget.onSend,
                  child: Icon(
                    widget.running ? LucideIcons.square : LucideIcons.arrowUp,
                    size: FoxyIconSize.md,
                    semanticLabel: widget.running ? '停止' : '发送（Enter）',
                  ),
                ),
              )
            else
              ShadButton.outline(
                size: ShadButtonSize.sm,
                onPressed: widget.onConfigure,
                child: const Text('前往设置'),
              ),
          ],
        ),
      ),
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
}
