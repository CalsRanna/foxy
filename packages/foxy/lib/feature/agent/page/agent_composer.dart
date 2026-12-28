import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

class AgentComposer extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool running;
  final bool configured;
  final bool ready;
  final String? modelName;
  final AgentRecordContext? recordContext;
  final VoidCallback? onClearRecordContext;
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
    this.recordContext,
    this.onClearRecordContext,
    required this.onSend,
    required this.onStop,
    required this.onConfigure,
  });

  @override
  State<AgentComposer> createState() => _AgentComposerState();
}

class _AgentComposerState extends State<AgentComposer> {
  var _hovered = false;

  bool get _canEdit => widget.ready && widget.configured && !widget.running;

  bool get _canSend => _canEdit && widget.controller.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final inputStyle = TextStyle(
      fontSize: FoxyTheme.fontSizeBody,
      fontWeight: FoxyTheme.fontWeightRegular,
      height: FoxyTheme.lineHeightBody,
      color: colors.foreground,
    );
    final recordContext = widget.recordContext;
    final hintText = !widget.ready
        ? context.t.assistant.agentComposer.loadingModelConfiguration
        : widget.running
        ? context.t.assistant.agentComposer.generatingAResponseCanContinueAsking
        : !widget.configured
        ? context.t.assistant.agentComposer.configureTheAiModelInThe
        : recordContext != null
        ? context.t.assistant.agentComposer.aroundPlusYourQuestions(
            recordContext.displayLabelFor(context.t),
          )
        : context.t.assistant.agentComposer.questionsToScholarsForExampleAbout;
    final hintColor = !widget.ready || widget.running
        ? colors.mutedForeground.withValues(alpha: FoxyTheme.alphaMuted)
        : colors.mutedForeground;
    final input = Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) => _handleKey(event),
      child: TextField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        enabled: widget.ready && widget.configured,
        readOnly: widget.running,
        minLines: 2,
        maxLines: 7,
        keyboardType: TextInputType.multiline,
        textInputAction: TextInputAction.newline,
        style: inputStyle,
        decoration: InputDecoration.collapsed(
          hintText: hintText,
          hintStyle: inputStyle.copyWith(color: hintColor),
        ).copyWith(hintMaxLines: 2),
      ),
    );

    final card = MouseRegion(
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: ListenableBuilder(
        listenable: Listenable.merge([widget.focusNode, widget.controller]),
        child: input,
        builder: (context, child) {
          final focused = _canEdit && widget.focusNode.hasFocus;
          final borderColor = focused
              ? colors.primary.withValues(alpha: FoxyTheme.alphaStrong)
              : _hovered && _canEdit
              ? colors.mutedForeground.withValues(alpha: FoxyTheme.alphaMuted)
              : colors.border;
          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: _canEdit ? widget.focusNode.requestFocus : null,
            child: AnimatedContainer(
              duration: FoxyTheme.motionDuration(context, FoxyTheme.motionFast),
              curve: FoxyTheme.motionCurve,
              margin: const EdgeInsets.only(
                top: FoxyTheme.spacingSm,
                bottom: FoxyTheme.spacingLg,
              ),
              decoration: BoxDecoration(
                color: colors.card,
                border: Border.all(color: borderColor),
                borderRadius: BorderRadius.circular(FoxyTheme.radiusLg),
                boxShadow: [
                  if (focused)
                    BoxShadow(
                      color: colors.primary.withValues(
                        alpha: FoxyTheme.alphaSubtle,
                      ),
                      blurRadius: 0,
                      spreadRadius: 3,
                    )
                  else
                    ...FoxyTheme.cardShadow(colors),
                  ...FoxyTheme.elevatedShadow(colors),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      FoxyTheme.spacingLg,
                      FoxyTheme.spacingMd,
                      FoxyTheme.spacingLg,
                      FoxyTheme.spacingXs,
                    ),
                    child: child!,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      FoxyTheme.spacingMd,
                      FoxyTheme.spacingXs,
                      FoxyTheme.spacingMd,
                      FoxyTheme.spacingMd,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: FoxyTheme.spacingSm,
                      children: [
                        Expanded(child: _buildFooterMeta(theme)),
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

    if (recordContext == null) return card;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: FoxyTheme.spacingSm),
          child: _buildRecordContextBar(theme, recordContext),
        ),
        card,
      ],
    );
  }

  Widget _buildActionButton(FoxyColorScheme colors) {
    if (widget.ready && !widget.configured && !widget.running) {
      return FoxyButton.outline(
        size: FoxyButtonSize.sm,
        onPressed: widget.onConfigure,
        leading: const Icon(
          HugeIcons.strokeRoundedSettings02,
          size: FoxyTheme.iconSizeSm,
        ),
        child: Text(context.t.common.openSettings),
      );
    }

    final isPrimary = widget.running || _canSend;
    final backgroundColor = isPrimary ? null : colors.muted;
    final foregroundColor = isPrimary ? null : colors.mutedForeground;

    return FoxyIconButton.primary(
      icon: widget.running
          ? HugeIcons.strokeRoundedStop
          : HugeIcons.strokeRoundedArrowUp02,
      size: FoxyIconButtonSize.md,
      semanticLabel: widget.running
          ? context.t.assistant.agentComposer.stop
          : context.t.assistant.agentComposer.sendEnter,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      enabled: isPrimary,
      onPressed: widget.running ? widget.onStop : widget.onSend,
    );
  }

  Widget _buildFooterMeta(FoxyThemeData theme) {
    final colors = theme.colors;
    final modelName = widget.modelName?.trim();
    final hasModel = widget.ready && modelName != null && modelName.isNotEmpty;
    final hint = !widget.ready
        ? context.t.assistant.agentComposer.loadingModelConfiguration2
        : !widget.configured && !widget.running
        ? context.t.assistant.agentComposer.modelServerNotConfigured
        : widget.running
        ? context.t.assistant.agentComposer.clickOnTheRightButtonTo
        : context.t.assistant.agentComposer.buildFooterMeta;

    return Row(
      spacing: FoxyTheme.spacingSm,
      children: [
        if (hasModel)
          Flexible(
            child: FoxyBadge.neutral(
              modelName,
              foregroundColor: colors.mutedForeground,
              leading: const Icon(HugeIcons.strokeRoundedSparkles),
            ),
          ),
        Expanded(
          child: Text(
            hint,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: FoxyTheme.fontSizeSmall,
              color: colors.mutedForeground,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecordContextBar(
    FoxyThemeData theme,
    AgentRecordContext recordContext,
  ) {
    final colors = theme.colors;
    final summaryPreview = recordContext.summaryPreview;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        FoxyTheme.spacingMd,
        FoxyTheme.spacingSm,
        FoxyTheme.spacingSm,
        FoxyTheme.spacingSm,
      ),
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: FoxyTheme.alphaSubtle),
        border: Border.all(
          color: colors.primary.withValues(alpha: FoxyTheme.alphaMuted),
        ),
        borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
      ),
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Icon(
            HugeIcons.strokeRoundedDatabase,
            size: FoxyTheme.iconSizeSm,
            color: colors.primary,
          ),
          Text(
            context.t.assistant.agentComposer.currentRecord,
            style: TextStyle(
              fontSize: FoxyTheme.fontSizeSmall,
              color: colors.primary,
              fontWeight: FoxyTheme.fontWeightMedium,
            ),
          ),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: recordContext.displayLabelFor(context.t),
                    style: TextStyle(
                      color: colors.foreground,
                      fontWeight: FoxyTheme.fontWeightMedium,
                    ),
                  ),
                  if (summaryPreview != null)
                    TextSpan(
                      text: ' · $summaryPreview',
                      style: TextStyle(color: colors.mutedForeground),
                    ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: FoxyTheme.fontSizeSmall),
            ),
          ),
          if (widget.onClearRecordContext != null)
            FoxyIconButton.ghost(
              icon: HugeIcons.strokeRoundedCancel01,
              size: FoxyIconButtonSize.xs,
              semanticLabel:
                  context.t.assistant.agentComposer.clearTheContextOfTheRecord,
              foregroundColor: colors.mutedForeground,
              onPressed: widget.onClearRecordContext!,
            ),
        ],
      ),
    );
  }

  KeyEventResult _handleKey(KeyEvent event) {
    final key = event.logicalKey;
    final keyboard = HardwareKeyboard.instance;
    if (!_canEdit ||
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
