import 'dart:async';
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
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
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
  static const _toolCallPrefix = '调用 ';
  static const _toolFailurePrefix = '工具失败：';
  static const _starterPrompts = [
    (icon: LucideIcons.package, label: '统计各品质物品数量'),
    (icon: LucideIcons.swords, label: '查询 80 级以上的精英生物'),
    (icon: LucideIcons.sparkles, label: '查找包含传送效果的法术'),
  ];
  static const _sessionListWidth = 240.0;
  static const _workspaceMaxWidth = 840.0;
  static const _workspaceMinPadding = 24.0;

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
  var _newSessionHovered = false;
  String? _hoveredSessionId;
  int? _handledLaunchToken;

  bool get _isMac => Theme.of(context).platform == TargetPlatform.macOS;

  @override
  Widget build(BuildContext context) {
    final divider = VerticalDivider(
      color: FoxyTheme.colorsOf(context).border,
      thickness: 1,
      width: 1,
    );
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
      if (mounted) _composerFocus.requestFocus();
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
            unawaited(viewModel.send());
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
    final isDark = theme.brightness == Brightness.dark;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingMd,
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
                      colors.primary.withValues(alpha: isDark ? 0.22 : 0.14),
                      colors.primary.withValues(alpha: isDark ? 0.10 : 0.05),
                    ],
                  ),
                  border: Border.all(
                    color: colors.primary.withValues(
                      alpha: isDark ? 0.30 : 0.20,
                    ),
                  ),
                  // Hero decorative emblem matches the composer's softer 12px radius.
                  // ignore: foxy_lint/use_foxy_radius
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: colors.primary.withValues(
                        alpha: isDark ? 0.16 : 0.10,
                      ),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  LucideIcons.astroid,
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
                      configured ? '冒险者，你想了解些什么？' : '配置 AI 模型',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.h3.copyWith(
                        color: colors.foreground,
                        fontSize: FoxyTheme.fontSizeTitle,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Text(
                      configured
                          ? '只读查询世界库、角色与账号库、DBC 数据及 Foxy 功能入口'
                          : '在「设置 → ${SettingSection.preferences.label}」配置模型服务商后即可开始对话',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.muted.copyWith(
                        fontSize: FoxyTheme.fontSizeBody,
                        height: 1.5,
                        color: colors.mutedForeground,
                      ),
                    ),
                  ),
                ],
              ),
              if (configured)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: FoxyTheme.spacingSm,
                    runSpacing: FoxyTheme.spacingSm,
                    children: _starterPrompts
                        .map(
                          (prompt) => ShadButton.outline(
                            size: ShadButtonSize.sm,
                            backgroundColor: colors.card,
                            hoverBackgroundColor: colors.accent.withValues(
                              alpha: 0.7,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            leading: Icon(
                              prompt.icon,
                              size: FoxyTheme.iconSizeSm,
                              color: colors.mutedForeground,
                            ),
                            onPressed: () => _sendStarterPrompt(prompt.label),
                            child: Text(
                              prompt.label,
                              style: theme.textTheme.small.copyWith(
                                fontSize: FoxyTheme.fontSizeSmall,
                                fontWeight: FontWeight.w400,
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
    );
  }

  Widget _buildMessage(AgentChatMessage message, {bool canCopy = false}) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final isDark = theme.brightness == Brightness.dark;
    switch (message.role) {
      case AgentChatRole.user:
        final contextLabel = message.contextLabel;
        return Align(
          alignment: Alignment.centerRight,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Container(
              margin: const EdgeInsets.only(top: 14, bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: isDark ? 0.18 : 0.10),
                border: Border.all(
                  color: colors.primary.withValues(alpha: isDark ? 0.30 : 0.22),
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
                          LucideIcons.database,
                          size: FoxyTheme.iconSizeSm,
                          color: colors.primary,
                        ),
                        Flexible(
                          child: Text(
                            contextLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.muted.copyWith(
                              fontSize: FoxyTheme.fontSizeSmall,
                              color: colors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  SelectableText(
                    message.text,
                    style: theme.textTheme.p.copyWith(
                      fontSize: FoxyTheme.fontSizeBody,
                      height: 1.5,
                      color: colors.foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      case AgentChatRole.assistant:
        if (message.text.isEmpty && viewModel.running.value) {
          return _buildStepStatus('思考中', thinking: true);
        }
        final text = message.text.isEmpty ? '（无回复）' : message.text;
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
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: SelectableText(
            message.text,
            style: theme.textTheme.small.copyWith(color: colors.destructive),
          ),
        );
      case AgentChatRole.tool:
        if (viewModel.isToolInProgress(message)) {
          return _buildStepStatus(
            message.text,
            thinking: false,
            runningTool: true,
            icon: LucideIcons.wrench,
          );
        }
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            spacing: FoxyTheme.spacingXs,
            children: [
              Icon(
                LucideIcons.wrench,
                size: FoxyTheme.iconSizeSm,
                color: theme.colors.mutedForeground,
              ),
              Expanded(
                child: Text(
                  message.text,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.muted.copyWith(
                    fontSize: FoxyTheme.fontSizeSmall,
                    height: 1.5,
                    color: colors.mutedForeground,
                  ),
                ),
              ),
            ],
          ),
        );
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

    // Calls and failures share the same role in saved sessions.
    final tools = group.where((message) => message.role == AgentChatRole.tool);
    final callCount = tools
        .where((message) => message.text.startsWith(_toolCallPrefix))
        .length;
    final hasReasoning = group.any(
      (message) => message.role == AgentChatRole.reasoning,
    );
    if (!hasReasoning && callCount < 2) {
      return Column(children: group.map(_buildMessage).toList());
    }

    final thinking = group.any(viewModel.isReasoningInProgress);
    final runningTool = tools.any(viewModel.isToolInProgress);
    final failureCount = tools
        .where((message) => message.text.startsWith(_toolFailurePrefix))
        .length;
    final totalReasoningMs = group
        .where((message) => message.role == AgentChatRole.reasoning)
        .fold<int>(0, (sum, message) => sum + (message.durationMs ?? 0));
    final failureSummary = failureCount == 0 ? '' : '，$failureCount 次失败';
    final label = [
      if (thinking)
        '思考中'
      else if (runningTool)
        '工具执行中'
      else if (hasReasoning)
        _reasoningLabel(totalReasoningMs),
      if (callCount > 0) '工具调用（$callCount 次$failureSummary）',
    ].join(' · ');
    return AgentStepDisclosure(
      key: ValueKey((group.first, true)),
      storageId: ('group', group.first),
      maxHeight: callCount > 0 ? 320 : null,
      title: _buildStepStatus(
        label,
        thinking: thinking,
        runningTool: runningTool,
        icon: callCount > 0 ? LucideIcons.wrench : LucideIcons.brain,
      ),
      children: [
        for (final message in group)
          if (message.role == AgentChatRole.reasoning)
            _buildReasoningStep(message, nested: true)
          else
            _buildToolStep(message),
      ],
    );
  }

  Widget _buildMessageList(double horizontalPadding) {
    return SignalBuilder(
      builder: (_) {
        if (!viewModel.ready.value) return const SizedBox.shrink();

        final sessionId = viewModel.activeSessionId.value;
        final messages = viewModel.messages.value;
        if (messages.isEmpty) {
          return _buildEmptyState(viewModel.provider.value != null);
        }
        final copyableReplies = _copyableAssistantMessages(
          messages,
          running: viewModel.running.value,
        );
        final groups = <List<AgentChatMessage>>[];
        for (final message in messages) {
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
              child: NotificationListener<ScrollUpdateNotification>(
                onNotification: (notification) {
                  if (notification.depth == 0 && !_programmaticScroll) {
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
                      vertical: 16,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 12,
              child: Center(
                child: ValueListenableBuilder<bool>(
                  valueListenable: _followingBottom,
                  builder: (context, following, _) => following
                      ? const SizedBox.shrink()
                      : ShadTooltip(
                          builder: (_) => const Text('回到底部'),
                          child: ShadButton.outline(
                            width: FoxyTheme.buttonSizeMd,
                            height: FoxyTheme.buttonSizeMd,
                            padding: EdgeInsets.zero,
                            backgroundColor: FoxyTheme.colorsOf(context).card,
                            decoration: const ShadDecoration(
                              shape: BoxShape.circle,
                            ),
                            shadows: [
                              BoxShadow(
                                color: FoxyTheme.colorsOf(context)
                                    .hoverShadowColor,
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                            onPressed: _followBottom,
                            child: const Icon(
                              LucideIcons.arrowDown,
                              size: FoxyTheme.iconSizeMd,
                              semanticLabel: '回到底部',
                            ),
                          ),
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
      nested: nested,
      title: _buildStepStatus(
        thinking ? '思考中' : _reasoningLabel(message.durationMs ?? 0),
        thinking: thinking && !nested,
      ),
      children: [
        if (message.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: _buildMessage(message),
          ),
      ],
    );
  }

  Widget _buildSessionList() {
    final theme = FoxyTheme.of(context);
    final header = Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: ShadButton.ghost(
        width: double.infinity,
        expands: true,
        size: ShadButtonSize.sm,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        foregroundColor: theme.colors.foreground,
        onPressed: _startNewSession,
        onHoverChange: (hovered) =>
            setState(() => _newSessionHovered = hovered),
        child: Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            const Icon(LucideIcons.plus, size: FoxyTheme.iconSizeMd),
            const Expanded(child: Text('新建会话', textAlign: TextAlign.left)),
            if (_newSessionHovered) FoxyKbd(_isMac ? '⌘N' : 'Ctrl+N'),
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
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Icon(
                      LucideIcons.messageSquare,
                      size: FoxyTheme.iconSizeMd,
                      color: theme.colors.mutedForeground.withValues(
                        alpha: 0.6,
                      ),
                    ),
                    Text(
                      '暂无历史会话',
                      style: theme.textTheme.muted.copyWith(
                        fontSize: FoxyTheme.fontSizeSmall,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            itemCount: sessions.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
                  child: Text(
                    '会话',
                    style: theme.textTheme.muted.copyWith(
                      fontSize: FoxyTheme.fontSizeSmall,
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
      color: theme.colors.card,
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
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: ShadButton.ghost(
        width: double.infinity,
        height: 0,
        expands: true,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        backgroundColor: active ? colors.primary.withValues(alpha: 0.10) : null,
        hoverBackgroundColor: active
            ? colors.primary.withValues(alpha: 0.14)
            : colors.foreground.withValues(alpha: 0.06),
        onPressed: () => unawaited(viewModel.selectSession(meta.id)),
        onHoverChange: (hovered) {
          if (hovered || _hoveredSessionId == meta.id) {
            setState(() => _hoveredSessionId = hovered ? meta.id : null);
          }
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 20),
          child: Row(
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
                    fontWeight: FontWeight.w500,
                    color: foreground,
                  ),
                ),
              ),
              if (running)
                Semantics(
                  label: '生成中',
                  child: ProgressIndicatorTheme(
                    data: ProgressIndicatorThemeData(color: foreground),
                    child: const FoxyLoadingIndicator(size: 14, strokeWidth: 2),
                  ),
                )
              else if (_hoveredSessionId == meta.id)
                ShadTooltip(
                  builder: (_) => const Text('删除会话'),
                  child: Semantics(
                    button: true,
                    label: '删除会话',
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => unawaited(_confirmDelete(meta)),
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: Icon(
                          LucideIcons.trash,
                          size: FoxyTheme.iconSizeSm,
                          color: foreground.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepStatus(
    String label, {
    required bool thinking,
    bool runningTool = false,
    bool isError = false,
    IconData icon = LucideIcons.brain,
  }) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final foreground = isError ? colors.destructive : colors.mutedForeground;
    final text = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.muted.copyWith(
        fontSize: FoxyTheme.fontSizeSmall,
        height: 1.5,
        color: foreground,
      ),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingXs,
      children: [
        Icon(icon, size: FoxyTheme.iconSizeSm, color: foreground),
        Flexible(
          child: thinking || runningTool
              ? AgentStepShimmer(colors: colors, child: text)
              : text,
        ),
      ],
    );
  }

  Widget _buildToolStep(AgentChatMessage message) {
    final text = message.text;
    final String label;
    final String details;
    var isError = false;
    if (text.startsWith(_toolCallPrefix)) {
      final argumentsStart = text.indexOf(' ', _toolCallPrefix.length);
      label = argumentsStart == -1 ? text : text.substring(0, argumentsStart);
      details = argumentsStart == -1
          ? '未记录参数'
          : text.substring(argumentsStart + 1);
    } else if (text.startsWith(_toolFailurePrefix)) {
      label = '工具失败';
      details = text.substring(_toolFailurePrefix.length);
      isError = true;
    } else {
      return _buildMessage(message);
    }

    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    return AgentStepDisclosure(
      key: ValueKey(('tool', message)),
      storageId: ('tool', message),
      nested: true,
      title: _buildStepStatus(
        label,
        thinking: false,
        isError: isError,
        icon: isError ? LucideIcons.circleAlert : LucideIcons.wrench,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: SelectionArea(
            child: Text(
              details,
              style: theme.textTheme.muted.copyWith(
                fontSize: FoxyTheme.fontSizeSmall,
                height: 1.5,
                color: isError ? colors.destructive : colors.mutedForeground,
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
      title: '删除会话',
      description: '确定删除「${meta.title}」吗？',
      confirmText: '删除',
      destructive: true,
    );
    if (!confirmed) return;
    try {
      await viewModel.deleteSession(meta.id);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('删除会话失败：${FoxyExceptions.message(error)}');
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
        DialogUtil.instance.error('未找到对应的 Foxy 页面：$label');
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

  Future<void> _openExternalLink(Uri uri) async {
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      if (mounted) DialogUtil.instance.error('无法打开链接：$uri');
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
        .any((feature) => feature.routerMenu == menu.name);
    return pinned ? null : RouterMenu.more;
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
    unawaited(viewModel.send());
  }

  void _startNewSession() {
    viewModel.startNewSession();
    _composerFocus.requestFocus();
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

  static String _reasoningLabel(int durationMs) {
    if (durationMs < 1000) return '已思考';
    final seconds = (durationMs / 1000).round();
    if (seconds < 60) return '已思考 $seconds 秒';
    final minutes = seconds ~/ 60;
    final remainder = seconds % 60;
    return remainder == 0 ? '已思考 $minutes 分' : '已思考 $minutes 分 $remainder 秒';
  }
}
