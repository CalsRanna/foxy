import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/model/agent_chat_session.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/agent/page/agent_composer.dart';
import 'package:foxy/feature/agent/page/agent_message_widgets.dart';
import 'package:foxy/feature/agent/view_model/agent_view_model.dart';
import 'package:foxy/shared/ui/common/foxy_markdown.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class AgentPage extends StatefulWidget {
  final AgentRecordContext? initialRecordContext;
  final int contextLaunchToken;

  const AgentPage({
    super.key,
    this.initialRecordContext,
    this.contextLaunchToken = 0,
  });

  @override
  State<AgentPage> createState() => _AgentPageState();
}

class _AgentPageState extends State<AgentPage> {
  static final _toolCallPrefix = FoxyTexts.chinese.resolve(
    FoxyMsg.metadataAgentPageCall,
  );
  static final _toolFailurePrefix = FoxyTexts.chinese.resolve(
    FoxyMsg.metadataAgentPageToolsFailed,
  );
  static const _starterPrompts = [
    (
      icon: HugeIcons.strokeRoundedPackage,
      label: FoxyMsg.metadataAgentPageCountItemsByQuality,
    ),
    (
      icon: HugeIcons.strokeRoundedSwords,
      label: FoxyMsg.metadataAgentPageFindEliteAbove80,
    ),
    (
      icon: HugeIcons.strokeRoundedSparkles,
      label: FoxyMsg.metadataAgentPageFindTeleportSpells,
    ),
  ];
  static const _sessionListWidth = 240.0;
  static const _workspaceMaxWidth = 840.0;
  static const _workspaceMinPadding = FoxyTheme.spacingXl;

  final viewModel = GetIt.instance.get<AgentViewModel>();
  final scrollController = ScrollController(keepScrollOffset: false);
  late final _followingBottom = ValueNotifier(true);
  late final _settlingScroll = ValueNotifier(false);
  late final _composerFocus = FocusNode();

  void Function()? _messageSubscription;
  String? _displayedSessionId;
  var _hasDisplayedSession = false;
  var _settleFrames = 0;
  late bool _scrollScheduled = false;
  var _programmaticScroll = false;
  int? _handledLaunchToken;

  bool get _isMac => Theme.of(context).platform == TargetPlatform.macOS;

  @override
  Widget build(BuildContext context) {
    const divider = VerticalDivider(width: 1);
    return CallbackShortcuts(
      bindings: {
        FoxyShortcut.newAgentSession.activator(isMac: _isMac): _startNewSession,
      },
      child: FocusScope(
        autofocus: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: _sessionListWidth, child: _buildSessionList()),
            divider,
            Expanded(child: _buildWorkspace()),
          ],
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant AgentPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialRecordContext != null &&
        widget.contextLaunchToken != _handledLaunchToken) {
      _applyInitialRecordContextIfNeeded();
    }
  }

  @override
  void dispose() {
    _messageSubscription?.call();
    _followingBottom.dispose();
    _settlingScroll.dispose();
    _composerFocus.dispose();
    scrollController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _applyInitialRecordContextIfNeeded();
    unawaited(viewModel.initSignals());
    _messageSubscription = effect(() {
      final ready = viewModel.ready.value;
      final sessionId = viewModel.activeSessionId.value;
      final messages = viewModel.messages.value;
      if (!ready) return;
      final switched =
          !_hasDisplayedSession || _displayedSessionId != sessionId;
      if (switched) {
        _hasDisplayedSession = true;
        _displayedSessionId = sessionId;
        _followingBottom.value = true;
        _settleFrames = 0;
        _settlingScroll.value = messages.isNotEmpty;
      } else if (messages.isEmpty) {
        _finishSettlingScroll();
      }
      _scrollToBottom();
    });
  }

  void _applyInitialRecordContextIfNeeded() {
    final recordContext = widget.initialRecordContext;
    if (recordContext == null) return;
    if (_handledLaunchToken == widget.contextLaunchToken) return;
    _handledLaunchToken = widget.contextLaunchToken;
    viewModel.startSessionWithContext(recordContext);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted &&
          viewModel.ready.peek() &&
          viewModel.provider.peek() != null) {
        _composerFocus.requestFocus();
      }
    });
  }

  Widget _buildComposer() {
    return SignalBuilder(
      builder: (_) {
        final provider = viewModel.provider.value;
        return AgentComposer(
          controller: viewModel.draftController.controller,
          focusNode: _composerFocus,
          running: viewModel.running.value,
          configured: provider != null,
          ready: viewModel.ready.value,
          modelName: provider?.model,
          recordContext: viewModel.attachedContext.value,
          onClearRecordContext: viewModel.clearRecordContext,
          onSend: () {
            _followBottom();
            unawaited(viewModel.send(texts: context.t));
          },
          onStop: viewModel.stop,
          onConfigure: () => GetIt.instance
              .get<RouterFacade>()
              .navigateToSettings(SettingSection.preferences),
        );
      },
    );
  }

  Widget _buildEmptyState(bool configured) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: FoxyTheme.spacingXl,
          vertical: FoxyTheme.spacingLg,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: (constraints.maxHeight - FoxyTheme.spacingLg * 2).clamp(
              0.0,
              double.infinity,
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: FoxyTheme.spacingLg,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          colors.primary.withValues(
                            alpha: FoxyTheme.alphaSubtle,
                          ),
                          colors.primary.withValues(alpha: 0),
                        ],
                      ),
                      border: Border.all(
                        color: colors.primary.withValues(
                          alpha: FoxyTheme.alphaMuted,
                        ),
                      ),
                      borderRadius: BorderRadius.circular(FoxyTheme.radiusLg),
                      boxShadow: [
                        BoxShadow(
                          color: colors.primary.withValues(
                            alpha: FoxyTheme.alphaSubtle,
                          ),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      HugeIcons.strokeRoundedAiSparkles,
                      // Hero decorative emblem is intentionally larger than UI icons.
                      // ignore: foxy_lint/use_foxy_icon_size
                      size: 24,
                      color: colors.primary,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: FoxyTheme.spacingXs,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          configured
                              ? context.t.assistant.agent.welcomePrompt
                              : context.t.assistant.agent.configureAiModel,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: colors.foreground,
                            fontSize: FoxyTheme.fontSizeTitle,
                            fontWeight: FoxyTheme.fontWeightSemibold,
                          ),
                        ),
                      ),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: Text(
                          configured
                              ? context.t.assistant.agent.emptyStateDescription
                              : context.t.assistant.agent
                                    .emptyStateConfigureModel(
                                      context.t.resolve(
                                        SettingSection.preferences.label,
                                      ),
                                    ),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: FoxyTheme.fontSizeBody,
                            height: FoxyTheme.lineHeightBody,
                            color: colors.mutedForeground,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (configured)
                    Padding(
                      padding: const EdgeInsets.only(top: FoxyTheme.spacingSm),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        spacing: FoxyTheme.spacingSm,
                        runSpacing: FoxyTheme.spacingSm,
                        children: _starterPrompts
                            .map(
                              (prompt) => FoxyButton.outline(
                                size: FoxyButtonSize.sm,
                                backgroundColor: colors.card,
                                leading: Icon(
                                  prompt.icon,
                                  size: FoxyTheme.iconSizeSm,
                                  color: colors.mutedForeground,
                                ),
                                onPressed: () => _sendStarterPrompt(
                                  context.t.resolve(prompt.label),
                                ),
                                child: Text(
                                  context.t.resolve(prompt.label),
                                  style: TextStyle(
                                    fontSize: FoxyTheme.fontSizeSmall,
                                    fontWeight: FoxyTheme.fontWeightRegular,
                                    color: colors.foreground,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessage(AgentChatMessage message, {bool canCopy = false}) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    switch (message.role) {
      case AgentChatRole.user:
        final contextLabel = message.contextLabel;
        return Align(
          alignment: Alignment.centerRight,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Container(
              margin: const EdgeInsets.only(
                top: FoxyTheme.spacingLg,
                bottom: FoxyTheme.spacingSm,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: FoxyTheme.spacingLg,
                vertical: FoxyTheme.spacingMd,
              ),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: FoxyTheme.alphaSubtle),
                border: Border.all(
                  color: colors.primary.withValues(alpha: FoxyTheme.alphaMuted),
                ),
                borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: FoxyTheme.spacingXs,
                children: [
                  if (contextLabel != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: FoxyTheme.spacingXs,
                      children: [
                        Icon(
                          HugeIcons.strokeRoundedDatabase,
                          size: FoxyTheme.iconSizeSm,
                          color: colors.primary,
                        ),
                        Flexible(
                          child: Text(
                            contextLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: FoxyTheme.fontSizeSmall,
                              color: colors.primary,
                              fontWeight: FoxyTheme.fontWeightMedium,
                            ),
                          ),
                        ),
                      ],
                    ),
                  SelectableText(
                    message.text,
                    style: TextStyle(
                      fontSize: FoxyTheme.fontSizeBody,
                      height: FoxyTheme.lineHeightBody,
                      color: colors.foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      case AgentChatRole.assistant:
        final text = message.text.isEmpty
            ? context.t.assistant.agent.noReply
            : message.displayText(context.t);
        return AgentAssistantReply(
          key: ValueKey(('assistant', message)),
          text: text,
          canCopy: canCopy,
          onLinkTap: _handleMarkdownLinkTap,
        );
      case AgentChatRole.reasoning:
        return FoxyMarkdown(
          message.text,
          muted: true,
          onLinkTap: _handleMarkdownLinkTap,
        );
      case AgentChatRole.error:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingXs),
          child: SelectableText(
            message.displayText(context.t),
            style: TextStyle(
              fontSize: FoxyTheme.fontSizeBody,
              fontWeight: FoxyTheme.fontWeightMedium,
              color: colors.destructive,
            ),
          ),
        );
      case AgentChatRole.tool:
        return _buildToolStep(message);
    }
  }

  Widget _buildMessageGroup(
    List<AgentChatMessage> group, {
    required Set<AgentChatMessage> copyableReplies,
  }) {
    if (group.length == 1) {
      final message = group.single;
      return message.role == AgentChatRole.reasoning
          ? _buildReasoningStep(message, nested: false)
          : _buildMessage(message, canCopy: copyableReplies.contains(message));
    }

    // Older sessions may have separate failure rows.
    final tools = group.where((message) => message.role == AgentChatRole.tool);
    final callCount = tools.where(_isToolCall).length;
    final hasReasoning = group.any(
      (message) => message.role == AgentChatRole.reasoning,
    );
    if (!hasReasoning && callCount < 2) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: group.map(_buildMessage).toList(),
      );
    }

    final thinking = group.any(viewModel.isReasoningInProgress);
    final runningTool = tools.any(viewModel.isToolInProgress);
    final failureCount = tools
        .where(
          (message) =>
              message.toolFailed || message.text.startsWith(_toolFailurePrefix),
        )
        .length;
    final totalReasoningMs = group
        .where((message) => message.role == AgentChatRole.reasoning)
        .fold<int>(0, (sum, message) => sum + (message.durationMs ?? 0));
    final failureSummary = failureCount == 0
        ? ''
        : context.t.assistant.agent.secondFailure('$failureCount');
    final label = [
      if (thinking)
        context.t.assistant.agent.thinking
      else if (runningTool)
        context.t.assistant.agent.toolsUnderImplementation
      else if (hasReasoning)
        _reasoningLabel(totalReasoningMs),
      if (callCount > 0)
        context.t.assistant.agent.toolsCallNumbers(
          callCount: '$callCount',
          failureSummary: failureSummary,
        ),
    ].join(' · ');
    return AgentStepDisclosure(
      key: ValueKey((group.first, true)),
      storageId: ('group', group.first),
      maxHeight: callCount > 0 ? 320 : null,
      title: _buildStepStatus(label, active: thinking || runningTool),
      children: [
        for (final message in group)
          if (message.role == AgentChatRole.reasoning)
            _buildReasoningStep(message, nested: true)
          else
            _buildToolStep(message, nested: true),
      ],
    );
  }

  Widget _buildMessageList(double horizontalPadding) {
    return SignalBuilder(
      builder: (_) {
        if (!viewModel.ready.value) {
          return const Center(child: FoxyLoadingIndicator());
        }

        final sessionId = viewModel.activeSessionId.value;
        final messages = viewModel.messages.value;
        if (messages.isEmpty) {
          return _buildEmptyState(viewModel.provider.value != null);
        }
        final running = viewModel.running.value;
        final copyableReplies = _copyableAssistantMessages(
          messages,
          running: running,
        );
        final groups = <List<AgentChatMessage>>[];
        for (final message in messages) {
          if (running &&
              message.role == AgentChatRole.assistant &&
              message.text.isEmpty) {
            continue;
          }
          if (_isStep(message) &&
              groups.isNotEmpty &&
              _isStep(groups.last.first)) {
            groups.last.add(message);
          } else {
            groups.add([message]);
          }
        }
        return Stack(
          children: [
            Positioned.fill(
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.depth == 0 &&
                      !_programmaticScroll &&
                      !_settlingScroll.value &&
                      (notification is ScrollUpdateNotification ||
                          notification is ScrollMetricsNotification)) {
                    _followingBottom.value =
                        notification.metrics.extentAfter <= 1;
                  }
                  return false;
                },
                child: ValueListenableBuilder<bool>(
                  valueListenable: _settlingScroll,
                  builder: (context, settling, child) =>
                      Opacity(opacity: settling ? 0 : 1, child: child),
                  child: ListView.builder(
                    key: ValueKey(sessionId),
                    controller: scrollController,
                    itemCount: groups.length,
                    itemBuilder: (context, index) => _buildMessageGroup(
                      groups[index],
                      copyableReplies: copyableReplies,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: FoxyTheme.spacingLg,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: FoxyTheme.spacingMd,
              child: Center(
                child: ValueListenableBuilder<bool>(
                  valueListenable: _followingBottom,
                  builder: (context, following, _) => following
                      ? const SizedBox.shrink()
                      : FoxyIconButton.outline(
                          icon: HugeIcons.strokeRoundedArrowDown02,
                          size: FoxyIconButtonSize.md,
                          semanticLabel:
                              context.t.assistant.agent.scrollToBottom,
                          backgroundColor: FoxyTheme.colorsOf(context).card,
                          circle: true,
                          shadows: FoxyTheme.elevatedShadow(
                            FoxyTheme.colorsOf(context),
                          ),
                          onPressed: _followBottom,
                        ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildReasoningStep(AgentChatMessage message, {required bool nested}) {
    final thinking = viewModel.isReasoningInProgress(message);
    return AgentStepDisclosure(
      key: ValueKey(('reasoning', message, nested)),
      storageId: ('reasoning', message, nested),
      title: _buildStepStatus(
        thinking
            ? context.t.assistant.agent.thinking
            : _reasoningLabel(message.durationMs ?? 0),
        active: thinking && !nested,
      ),
      children: [
        if (message.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: FoxyTheme.spacingXs),
            child: _buildMessage(message),
          ),
      ],
    );
  }

  Widget _buildSessionList() {
    final colors = FoxyTheme.colorsOf(context);
    final header = Padding(
      padding: const EdgeInsets.fromLTRB(
        FoxyTheme.spacingMd,
        FoxyTheme.spacingMd,
        FoxyTheme.spacingMd,
        0,
      ),
      child: _AgentSessionTile(
        key: const ValueKey('new_session'),
        label: context.t.assistant.agent.newChat,
        active: false,
        onTap: _startNewSession,
        builder: (context, highlighted) => Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Icon(
              HugeIcons.strokeRoundedAdd01,
              size: FoxyTheme.iconSizeMd,
              color: colors.foreground,
            ),
            Expanded(
              child: Text(
                context.t.assistant.agent.newChat,
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontSize: FoxyTheme.fontSizeBody,
                  fontWeight: FoxyTheme.fontWeightRegular,
                  color: colors.foreground,
                ),
              ),
            ),
            if (highlighted)
              FoxyKbd(FoxyShortcut.newAgentSession.displayLabel(isMac: _isMac)),
          ],
        ),
      ),
    );
    final list = Expanded(
      child: SignalBuilder(
        builder: (_) {
          final sessions = viewModel.sessions.value;
          final activeId = viewModel.activeSessionId.value;
          final runningIds = viewModel.runningSessionIds;
          if (sessions.isEmpty) {
            if (!viewModel.ready.value) {
              return const Center(child: FoxyLoadingIndicator());
            }
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: FoxyTheme.spacingLg,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Icon(
                      HugeIcons.strokeRoundedMessageSquare,
                      size: FoxyTheme.iconSizeMd,
                      color: colors.mutedForeground.withValues(
                        alpha: FoxyTheme.alphaStrong,
                      ),
                    ),
                    Text(
                      context.t.assistant.agent.noPreviousChats,
                      style: TextStyle(
                        fontSize: FoxyTheme.fontSizeSmall,
                        color: colors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: FoxyTheme.spacingMd,
              vertical: FoxyTheme.spacingXs,
            ),
            itemCount: sessions.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(
                    FoxyTheme.spacingMd,
                    FoxyTheme.spacingMd,
                    FoxyTheme.spacingMd,
                    FoxyTheme.spacingXs,
                  ),
                  child: Text(
                    context.t.assistant.agent.conversation,
                    style: TextStyle(
                      fontSize: FoxyTheme.fontSizeSmall,
                      color: colors.mutedForeground,
                    ),
                  ),
                );
              }
              final session = sessions[index - 1];
              return _buildSessionTile(
                session,
                active: session.id == activeId,
                running: runningIds.contains(session.id),
              );
            },
          );
        },
      ),
    );
    return ColoredBox(
      color: colors.card,
      child: Column(children: [header, list]),
    );
  }

  Widget _buildSessionTile(
    AgentChatSessionMeta meta, {
    required bool active,
    required bool running,
  }) {
    final colors = FoxyTheme.colorsOf(context);
    final foreground = active ? colors.primary : colors.foreground;
    return Padding(
      key: ValueKey(meta.id),
      padding: const EdgeInsets.only(bottom: FoxyTheme.spacingXs),
      child: _AgentSessionTile(
        key: ValueKey(('tile', meta.id)),
        label: meta.title,
        active: active,
        onTap: () => unawaited(viewModel.selectSession(meta.id)),
        onSecondaryTap: (position) =>
            _showSessionContextMenu(context, meta, position, running: running),
        builder: (context, _) => Row(
          spacing: FoxyTheme.spacingXs,
          children: [
            Expanded(
              child: Text(
                meta.title,
                textAlign: TextAlign.start,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: FoxyTheme.fontSizeBody,
                  fontWeight: FoxyTheme.fontWeightRegular,
                  color: foreground,
                ),
              ),
            ),
            if (running)
              Semantics(
                label: context.t.assistant.agent.generating,
                child: FoxyLoadingIndicator(
                  size: FoxyTheme.iconSizeSm,
                  color: foreground,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepStatus(
    String label, {
    bool active = false,
    bool isError = false,
    int? maxLines = 1,
  }) {
    final colors = FoxyTheme.colorsOf(context);
    final foreground = isError ? colors.destructive : colors.mutedForeground;
    final text = Text(
      label,
      maxLines: maxLines,
      overflow: maxLines == null ? TextOverflow.clip : TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: FoxyTheme.fontSizeSmall,
        height: FoxyTheme.lineHeightBody,
        color: foreground,
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingXs),
      child: active ? AgentStepShimmer(colors: colors, child: text) : text,
    );
  }

  Widget _buildToolStep(AgentChatMessage message, {bool nested = false}) {
    if (!_isToolCall(message)) {
      return _buildStepStatus(
        message.text,
        isError: message.text.startsWith(_toolFailurePrefix),
        maxLines: null,
      );
    }
    final running = viewModel.isToolInProgress(message);
    final details = switch (message.toolResult?.output) {
      null =>
        running
            ? context.t.assistant.agent.toolsUnderImplementation
            : context.t.assistant.agent.noCallResultsRecorded,
      '' => context.t.assistant.agent.noReturnContent,
      final output => output,
    };
    final colors = FoxyTheme.colorsOf(context);
    return AgentStepDisclosure(
      key: ValueKey(('tool', message)),
      storageId: ('tool', message),
      title: _buildStepStatus(
        message.displayText(context.t),
        active: running && !nested,
        isError: message.toolFailed,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: FoxyTheme.spacingXs),
          child: SelectionArea(
            child: Builder(
              builder: (_) => Text(
                _formatToolOutput(details),
                style: TextStyle(
                  fontSize: FoxyTheme.fontSizeSmall,
                  height: FoxyTheme.lineHeightBody,
                  color: message.toolFailed
                      ? colors.destructive
                      : colors.mutedForeground,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWorkspace() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = math.max(
          _workspaceMinPadding,
          (constraints.maxWidth - _workspaceMaxWidth) / 2,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: _buildMessageList(horizontalPadding)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: _buildComposer(),
            ),
          ],
        );
      },
    );
  }

  Future<void> _confirmDelete(AgentChatSessionMeta meta) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: context.t.assistant.agent.deleteChat,
      description: context.t.assistant.agent.confirmDeleteChat(meta.title),
      confirmText: context.t.common.delete,
      destructive: true,
    );
    if (!confirmed) return;
    try {
      await viewModel.deleteSession(meta.id);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.assistant.agent.failedToDeleteSession(
          FoxyExceptions.describe(error),
        ),
      );
    }
  }

  void _finishSettlingScroll() {
    _settleFrames = 0;
    if (_settlingScroll.value) {
      _settlingScroll.value = false;
    }
  }

  void _followBottom() {
    _followingBottom.value = true;
    _scrollToBottom();
  }

  void _handleMarkdownLinkTap(String url, String title) {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return;
    final uri = Uri.tryParse(trimmed);
    if (uri == null) return;

    final scheme = uri.scheme.toLowerCase();
    if (scheme == 'foxy') {
      final resolver = GetIt.instance.isRegistered<RouteResolver>()
          ? GetIt.instance.get<RouteResolver>()
          : const RouteResolver();
      final resolved = resolver.resolveLink(trimmed);
      if (resolved == null) {
        final label = title.trim().isEmpty ? trimmed : title.trim();
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.assistant.agent.handleMarkdownLinkTap(label),
        );
        return;
      }
      if (!GetIt.instance.isRegistered<RouterFacade>()) return;
      final router = GetIt.instance.get<RouterFacade>();
      if (resolved.isDetailRoute) {
        router.pushDetail(route: resolved.route, menu: resolved.menu);
        return;
      }
      if (resolved.menu == RouterMenu.setting) {
        final args = resolved.route.args;
        if (args is SettingRouteArgs) {
          router.navigateToSettings(args.initialSection);
        } else {
          router.navigateToMenu(RouterMenu.setting);
        }
        return;
      }
      final parentMenu = _parentMenuFor(resolved.menu);
      router.navigateToMenu(resolved.menu, parentMenu: parentMenu);
      return;
    }

    if (scheme == 'http' || scheme == 'https') {
      unawaited(_openExternalLink(uri));
    }
  }

  bool _isStep(AgentChatMessage message) =>
      message.role == AgentChatRole.reasoning ||
      message.role == AgentChatRole.tool;

  bool _isToolCall(AgentChatMessage message) =>
      message.toolCallId != null || message.text.startsWith(_toolCallPrefix);

  Future<void> _openExternalLink(Uri uri) async {
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.assistant.agent.openLinkFailed('$uri'),
        );
      }
    } catch (_) {
      if (mounted) {
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.assistant.agent.openLinkFailed('$uri'),
        );
      }
    }
  }

  RouterMenu? _parentMenuFor(RouterMenu menu) {
    if (RouterMenu.sidebarMenus(const []).contains(menu)) return null;
    if (!GetIt.instance.isRegistered<FeatureStateViewModel>()) {
      return RouterMenu.more;
    }
    final pinned = GetIt.instance
        .get<FeatureStateViewModel>()
        .pinnedFeatures
        .value
        .any((feature) => feature.menu == menu);
    return pinned ? null : RouterMenu.more;
  }

  String _reasoningLabel(int durationMs) {
    if (durationMs < 1000) return context.t.assistant.agent.thinkingDone;
    final seconds = (durationMs / 1000).round();
    if (seconds < 60) {
      return context.t.assistant.agent.thinkingSeconds('$seconds');
    }
    final minutes = seconds ~/ 60;
    final remainder = seconds % 60;
    return remainder == 0
        ? context.t.assistant.agent.thinkingMin('$minutes')
        : context.t.assistant.agent.thinkingMinSec(
            minutes: '$minutes',
            remainder: '$remainder',
          );
  }

  void _scrollToBottom() {
    if (!_followingBottom.value || _scrollScheduled) return;
    _scrollScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollScheduled = false;
      if (!mounted) return;
      if (!_followingBottom.value || !scrollController.hasClients) {
        _finishSettlingScroll();
        return;
      }
      final position = scrollController.position;
      if (position.extentAfter <= 1) {
        _finishSettlingScroll();
        return;
      }
      _programmaticScroll = true;
      try {
        position.jumpTo(position.maxScrollExtent);
      } finally {
        _programmaticScroll = false;
      }
      if (_settlingScroll.value && ++_settleFrames >= 6) {
        _finishSettlingScroll();
        return;
      }
      // The lazy list can refine its scroll extent after the jump.
      _scrollToBottom();
    });
  }

  void _sendStarterPrompt(String prompt) {
    if (viewModel.running.peek()) return;
    viewModel.draftController.controller.text = prompt;
    _followBottom();
    unawaited(viewModel.send(texts: context.t));
  }

  void _showSessionContextMenu(
    BuildContext context,
    AgentChatSessionMeta meta,
    Offset position, {
    required bool running,
  }) {
    final destructive = FoxyTheme.colorsOf(context).destructive;
    FoxyContextMenu.show(
      context: context,
      position: position,
      items: [
        ShadContextMenuItem(
          enabled: !running,
          leading: Icon(
            HugeIcons.strokeRoundedDelete02,
            size: FoxyTheme.iconSizeMd,
            color: destructive,
          ),
          onPressed: () => unawaited(_confirmDelete(meta)),
          child: Text(
            context.t.common.delete,
            style: TextStyle(color: destructive),
          ),
        ),
      ],
    );
  }

  void _startNewSession() {
    viewModel.startNewSession();
    if (viewModel.ready.peek() && viewModel.provider.peek() != null) {
      _composerFocus.requestFocus();
    }
  }

  static Set<AgentChatMessage> _copyableAssistantMessages(
    List<AgentChatMessage> messages, {
    required bool running,
  }) {
    final result = Set<AgentChatMessage>.identity();
    AgentChatMessage? lastInTurn;
    for (final message in messages) {
      if (message.role == AgentChatRole.user) {
        if (lastInTurn != null) result.add(lastInTurn);
        lastInTurn = null;
      } else if (message.role == AgentChatRole.assistant &&
          message.text.isNotEmpty) {
        lastInTurn = message;
      } else if (message.role == AgentChatRole.error) {
        lastInTurn = null;
      }
    }
    if (!running && lastInTurn != null) {
      result.add(lastInTurn);
    }
    return result;
  }

  static String _formatToolOutput(String output) {
    final trimmed = output.trimLeft();
    if (!trimmed.startsWith('{') && !trimmed.startsWith('[')) return output;
    try {
      return const JsonEncoder.withIndent('  ').convert(jsonDecode(output));
    } on FormatException {
      return output;
    }
  }
}

class _AgentSessionTile extends StatefulWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  final void Function(Offset position)? onSecondaryTap;
  final Widget Function(BuildContext context, bool highlighted) builder;

  const _AgentSessionTile({
    super.key,
    required this.label,
    required this.active,
    required this.onTap,
    this.onSecondaryTap,
    required this.builder,
  });

  @override
  State<_AgentSessionTile> createState() => _AgentSessionTileState();
}

class _AgentSessionTileState extends State<_AgentSessionTile> {
  var _hovered = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final highlighted = _hovered || _focused;
    final backgroundColor = widget.active
        ? colors.primary.withValues(alpha: FoxyTheme.alphaSubtle)
        : (highlighted ? colors.accent : FoxyTheme.transparent);
    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowFocusHighlight: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            widget.onTap();
            return null;
          },
        ),
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          if (!_hovered) setState(() => _hovered = true);
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: Semantics(
          button: true,
          selected: widget.active,
          label: widget.label,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            onSecondaryTapDown: widget.onSecondaryTap != null
                ? (details) => widget.onSecondaryTap!(details.globalPosition)
                : null,
            child: Container(
              width: double.infinity,
              height: FoxyTheme.buttonSizeLg,
              padding: const EdgeInsets.symmetric(
                horizontal: FoxyTheme.spacingMd,
              ),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
              ),
              foregroundDecoration: _focused
                  ? BoxDecoration(
                      borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
                      border: Border.all(
                        color: colors.ring.withValues(
                          alpha: FoxyTheme.alphaStrong,
                        ),
                      ),
                    )
                  : null,
              child: widget.builder(context, highlighted),
            ),
          ),
        ),
      ),
    );
  }
}
