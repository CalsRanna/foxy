import 'dart:async';
import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/model/agent/agent_chat_session.dart';
import 'package:foxy/page/agent/agent_composer.dart';
import 'package:foxy/router/foxy_shortcut.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/setting_section.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/view_model/agent_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/markdown/foxy_markdown.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals_flutter/signals_flutter.dart';

@RoutePage()
class AgentPage extends StatefulWidget {
  const AgentPage({super.key});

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

  bool get _isMac => Theme.of(context).platform == TargetPlatform.macOS;

  @override
  Widget build(BuildContext context) {
    final divider = VerticalDivider(
      color: ShadTheme.of(context).colorScheme.border,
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
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxySpacing.md,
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
                spacing: FoxySpacing.xs,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      configured ? '冒险者，你想了解些什么？' : '配置 AI 模型',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.h3.copyWith(
                        color: colors.foreground,
                        fontSize: FoxyFontSize.title,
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
                        fontSize: FoxyFontSize.body,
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
                    spacing: FoxySpacing.sm,
                    runSpacing: FoxySpacing.sm,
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
                              size: FoxyIconSize.sm,
                              color: colors.mutedForeground,
                            ),
                            onPressed: () => _sendStarterPrompt(prompt.label),
                            child: Text(
                              prompt.label,
                              style: theme.textTheme.small.copyWith(
                                fontSize: FoxyFontSize.small,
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
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    switch (message.role) {
      case AgentChatRole.user:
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
                borderRadius: BorderRadius.circular(FoxyRadius.md),
              ),
              child: SelectableText(
                message.text,
                style: theme.textTheme.p.copyWith(
                  fontSize: FoxyFontSize.body,
                  height: 1.5,
                  color: colors.foreground,
                ),
              ),
            ),
          ),
        );
      case AgentChatRole.assistant:
        if (message.text.isEmpty && viewModel.running.value) {
          return _buildStepStatus('思考中', thinking: true);
        }
        final text = message.text.isEmpty ? '（无回复）' : message.text;
        return _AssistantReply(
          key: ValueKey(('assistant', message)),
          text: text,
          canCopy: canCopy,
        );
      case AgentChatRole.reasoning:
        return FoxyMarkdown(message.text, muted: true);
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
            spacing: FoxySpacing.xs,
            children: [
              Icon(
                LucideIcons.wrench,
                size: FoxyIconSize.sm,
                color: theme.colorScheme.mutedForeground,
              ),
              Expanded(
                child: Text(
                  message.text,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.muted.copyWith(
                    fontSize: FoxyFontSize.small,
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
    return _AgentStepDisclosure(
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
                            width: 34,
                            height: 34,
                            padding: EdgeInsets.zero,
                            backgroundColor: ShadTheme.of(context)
                                .colorScheme
                                .card,
                            decoration: const ShadDecoration(
                              shape: BoxShape.circle,
                            ),
                            shadows: [
                              BoxShadow(
                                color: FoxyTheme.hoverShadowColorOf(context),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                            onPressed: _followBottom,
                            child: const Icon(
                              LucideIcons.arrowDown,
                              size: FoxyIconSize.md,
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
    return _AgentStepDisclosure(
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
    final theme = ShadTheme.of(context);
    final header = Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: ShadButton.ghost(
        width: double.infinity,
        expands: true,
        size: ShadButtonSize.sm,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        foregroundColor: theme.colorScheme.foreground,
        onPressed: _startNewSession,
        onHoverChange: (hovered) =>
            setState(() => _newSessionHovered = hovered),
        child: Row(
          spacing: FoxySpacing.sm,
          children: [
            const Icon(LucideIcons.plus, size: FoxyIconSize.md),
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
                  spacing: FoxySpacing.sm,
                  children: [
                    Icon(
                      LucideIcons.messageSquare,
                      size: FoxyIconSize.md,
                      color: theme.colorScheme.mutedForeground.withValues(
                        alpha: 0.6,
                      ),
                    ),
                    Text(
                      '暂无历史会话',
                      style: theme.textTheme.muted.copyWith(
                        fontSize: FoxyFontSize.small,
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
                      fontSize: FoxyFontSize.small,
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
      color: theme.colorScheme.card,
      child: Column(children: [header, list]),
    );
  }

  Widget _buildSessionTile(
    AgentChatSessionMeta meta, {
    required bool active,
    required bool running,
  }) {
    final colors = ShadTheme.of(context).colorScheme;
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
            spacing: FoxySpacing.xs,
            children: [
              Expanded(
                child: Text(
                  meta.title,
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: FoxyFontSize.body,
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
                          size: FoxyIconSize.sm,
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
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final foreground = isError ? colors.destructive : colors.mutedForeground;
    final text = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.muted.copyWith(
        fontSize: FoxyFontSize.small,
        height: 1.5,
        color: foreground,
      ),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxySpacing.xs,
      children: [
        Icon(icon, size: FoxyIconSize.sm, color: foreground),
        Flexible(
          child: thinking || runningTool
              ? _StepShimmer(colors: colors, child: text)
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

    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    return _AgentStepDisclosure(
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
                fontSize: FoxyFontSize.small,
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

  bool _isStep(AgentChatMessage message) =>
      message.role == AgentChatRole.reasoning ||
      message.role == AgentChatRole.tool;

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

class _AgentStepDisclosure extends StatefulWidget {
  final Object storageId;
  final Widget title;
  final List<Widget> children;
  final double? maxHeight;
  final bool nested;

  const _AgentStepDisclosure({
    required super.key,
    required this.storageId,
    required this.title,
    required this.children,
    this.maxHeight,
    this.nested = false,
  });

  @override
  State<_AgentStepDisclosure> createState() => _AgentStepDisclosureState();
}

class _AgentStepDisclosureState extends State<_AgentStepDisclosure> {
  var _expanded = false;
  var _hovered = false;
  ScrollController? _contentScrollController;

  _StepStorageId get _storageIdentifier => _StepStorageId(widget.storageId);

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final header = _buildHeader(colors);
    final body = _buildAnimatedBody();
    final column = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        if (widget.maxHeight != null) Flexible(child: body) else body,
      ],
    );

    final maxHeight = widget.maxHeight;
    if (maxHeight == null) return column;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: column,
    );
  }

  @override
  void dispose() {
    _contentScrollController?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _expanded =
        PageStorage.maybeOf(context)
            ?.readState(context, identifier: _storageIdentifier) ==
        true;
  }

  Widget _buildAnimatedBody() {
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: widget.children,
    );
    final Widget bodyChild;
    if (widget.nested) {
      bodyChild = Padding(
        padding: const EdgeInsets.only(top: 2, bottom: 6),
        child: content,
      );
    } else if (widget.maxHeight != null) {
      final controller = _contentScrollController ??= ScrollController(
        keepScrollOffset: false,
      );
      bodyChild = Scrollbar(
        controller: controller,
        child: SingleChildScrollView(
          primary: false,
          controller: controller,
          padding: const EdgeInsets.only(top: 2, bottom: 6),
          child: content,
        ),
      );
    } else {
      bodyChild = Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 6),
        child: content,
      );
    }

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: _expanded ? 1 : 0, end: _expanded ? 1 : 0),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      builder: (context, factor, child) => factor == 0
          ? const SizedBox.shrink()
          : ClipRect(
              child: Align(
                alignment: Alignment.topCenter,
                heightFactor: factor,
                child: child,
              ),
            ),
      child: bodyChild,
    );
  }

  Widget _buildHeader(ShadColorScheme colors) {
    final hoverColor = colors.foreground.withValues(alpha: 0.05);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _toggle,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: widget.nested
              ? const EdgeInsets.symmetric(horizontal: 6, vertical: 5)
              : const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            color: _hovered ? hoverColor : hoverColor.withValues(alpha: 0),
            borderRadius: BorderRadius.circular(FoxyRadius.sm),
          ),
          child: Row(
            spacing: FoxySpacing.xs,
            children: [
              Flexible(child: widget.title),
              AnimatedRotation(
                turns: _expanded ? 0.25 : 0,
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                child: Icon(
                  LucideIcons.chevronRight,
                  size: FoxyIconSize.sm,
                  color: colors.mutedForeground.withValues(alpha: 0.75),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _setHovered(bool value) {
    if (_hovered == value) return;
    setState(() => _hovered = value);
  }

  void _toggle() {
    setState(() => _expanded = !_expanded);
    PageStorage.maybeOf(context)
        ?.writeState(context, _expanded, identifier: _storageIdentifier);
  }
}

class _AssistantReply extends StatefulWidget {
  final String text;
  final bool canCopy;

  const _AssistantReply({super.key, required this.text, required this.canCopy});

  @override
  State<_AssistantReply> createState() => _AssistantReplyState();
}

class _AssistantReplyState extends State<_AssistantReply> {
  var _hovered = false;
  var _copied = false;
  Timer? _copyFeedback;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final visible = _hovered || _copied;
    final label = _copied ? '已复制' : '复制回复';
    return MouseRegion(
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(top: 4, bottom: widget.canCopy ? 4 : 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FoxyMarkdown(widget.text),
            if (widget.canCopy)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: AnimatedOpacity(
                    opacity: visible ? 1 : 0,
                    duration: const Duration(milliseconds: 140),
                    child: IgnorePointer(
                      ignoring: !visible,
                      child: ShadTooltip(
                        builder: (_) => Text(label),
                        child: ShadButton.ghost(
                          width: 26,
                          height: 26,
                          padding: EdgeInsets.zero,
                          foregroundColor: colors.mutedForeground,
                          hoverBackgroundColor: colors.foreground.withValues(
                            alpha: 0.06,
                          ),
                          onPressed: _copy,
                          child: Icon(
                            _copied ? LucideIcons.check : LucideIcons.copy,
                            size: FoxyIconSize.sm,
                            semanticLabel: label,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _copyFeedback?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    try {
      await Clipboard.setData(ClipboardData(text: widget.text));
    } on PlatformException {
      if (mounted) DialogUtil.instance.error('复制回复失败');
      return;
    }
    if (!mounted) return;
    _copyFeedback?.cancel();
    setState(() => _copied = true);
    _copyFeedback = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  void _setHovered(bool value) {
    if (_hovered == value) return;
    setState(() => _hovered = value);
  }
}

class _StepShimmer extends StatefulWidget {
  final ShadColorScheme colors;
  final Widget child;

  const _StepShimmer({required this.colors, required this.child});

  @override
  State<_StepShimmer> createState() => _StepShimmerState();
}

class _StepShimmerState extends State<_StepShimmer>
    with SingleTickerProviderStateMixin {
  late final _animation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    final colors = widget.colors;
    return AnimatedBuilder(
      animation: _animation,
      child: widget.child,
      builder: (context, child) {
        final offset = _animation.value * 4 - 2;
        return ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment(offset - 1, 0),
            end: Alignment(offset + 1, 0),
            colors: [
              colors.mutedForeground,
              colors.foreground,
              colors.mutedForeground,
            ],
          ).createShader(bounds),
          child: child,
        );
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _animation.stop();
    } else if (!_animation.isAnimating) {
      unawaited(_animation.repeat());
    }
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }
}

final class _StepStorageId {
  final Object key;

  const _StepStorageId(this.key);

  @override
  int get hashCode => Object.hash(_StepStorageId, key);

  @override
  bool operator ==(Object other) => other is _StepStorageId && other.key == key;
}
