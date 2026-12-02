import 'dart:async';
import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/model/agent/agent_chat_session.dart';
import 'package:foxy/page/agent/agent_composer.dart';
import 'package:foxy/page/agent/agent_markdown.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/setting_section.dart';
import 'package:foxy/view_model/agent_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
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
  static const _starterPrompts = ['统计各品质物品数量', '查询 80 级以上的精英生物', '查找包含传送效果的法术'];
  static const _narrowBreakpoint = 900.0;
  static const _narrowSessionListWidth = 220.0;
  static const _sessionListWidth = 260.0;
  static const _workspaceMaxWidth = 840.0;
  static const _workspaceMinPadding = 24.0;

  final viewModel = GetIt.instance.get<AgentViewModel>();
  final scrollController = ScrollController(keepScrollOffset: false);
  late final _followingBottom = ValueNotifier(true);
  late final _composerFocus = FocusNode();

  void Function()? _messageSubscription;
  String? _displayedSessionId;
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
        SingleActivator(
          LogicalKeyboardKey.keyN,
          meta: _isMac,
          control: !_isMac,
          includeRepeats: false,
        ): _startNewSession,
      },
      child: FocusScope(
        autofocus: true,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final sessionListWidth = constraints.maxWidth < _narrowBreakpoint
                ? _narrowSessionListWidth
                : _sessionListWidth;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(width: sessionListWidth, child: _buildSessionList()),
                divider,
                Expanded(child: _buildWorkspace()),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageSubscription?.call();
    _followingBottom.dispose();
    _composerFocus.dispose();
    scrollController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    unawaited(viewModel.initSignals());
    _messageSubscription = viewModel.messages.subscribe((_) {
      final sessionId = viewModel.activeSessionId.peek();
      if (_displayedSessionId != sessionId) {
        _displayedSessionId = sessionId;
        _followingBottom.value = true;
      }
      _scrollToBottom();
    });
  }

  Widget _buildComposer() {
    return SignalBuilder(
      builder: (_) => AgentComposer(
        controller: viewModel.draftController.controller,
        focusNode: _composerFocus,
        running: viewModel.running.value,
        configured: viewModel.provider.value != null,
        ready: viewModel.ready.value,
        onSend: () {
          _followBottom();
          unawaited(viewModel.send());
        },
        onStop: viewModel.stop,
        onConfigure: () => GetIt.instance
            .get<RouterFacade>()
            .navigateToSettings(SettingSection.preferences),
      ),
    );
  }

  Widget _buildEmptyState(bool configured) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: FoxySpacing.md,
          children: [
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.10),
                border: Border.all(
                  color: colors.primary.withValues(alpha: 0.22),
                ),
                borderRadius: BorderRadius.circular(FoxyRadius.md),
              ),
              // Hero decorative emblem is intentionally larger than UI icons.
              // ignore: foxy_lint/use_foxy_icon_size
              child: Icon(LucideIcons.astroid, size: 24, color: colors.primary),
            ),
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
            if (!configured)
              Text(
                '在「设置 → 编辑偏好」配置模型服务商后即可开始对话。',
                textAlign: TextAlign.center,
                style: theme.textTheme.muted,
              )
            else
              Wrap(
                alignment: WrapAlignment.center,
                spacing: FoxySpacing.sm,
                runSpacing: FoxySpacing.sm,
                children: _starterPrompts
                    .map(
                      (prompt) => ShadButton.outline(
                        size: ShadButtonSize.sm,
                        backgroundColor: colors.card,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        onPressed: () => _sendStarterPrompt(prompt),
                        child: Text(
                          prompt,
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
          ],
        ),
      ),
    );
  }

  Widget _buildMessage(AgentChatMessage message) {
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
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 4, bottom: 10),
          child: AgentMarkdown(text),
        );
      case AgentChatRole.reasoning:
        return AgentMarkdown(message.text, muted: true);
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
                  ),
                ),
              ),
            ],
          ),
        );
    }
  }

  Widget _buildMessageGroup(List<AgentChatMessage> group) {
    if (group.length == 1) {
      final message = group.single;
      return message.role == AgentChatRole.reasoning
          ? _buildReasoningStep(message, nested: false)
          : _buildMessage(message);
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
    final failureSummary = failureCount == 0 ? '' : '，$failureCount 次失败';
    final label = [
      if (thinking)
        '思考中'
      else if (runningTool)
        '工具执行中'
      else if (hasReasoning)
        '推理过程',
      if (callCount > 0) '工具调用（$callCount 次$failureSummary）',
    ].join(' · ');
    return _AgentStepAccordion(
      key: PageStorageKey((group.first, true)),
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
                child: ListView.builder(
                  key: ValueKey(sessionId),
                  controller: scrollController,
                  itemCount: groups.length,
                  itemBuilder: (context, index) =>
                      _buildMessageGroup(groups[index]),
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 16,
                  ),
                ),
              ),
            ),
            Positioned(
              right: horizontalPadding + 8,
              bottom: 8,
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
          ],
        );
      },
    );
  }

  Widget _buildReasoningStep(AgentChatMessage message, {required bool nested}) {
    final thinking = viewModel.isReasoningInProgress(message);
    return _AgentStepAccordion(
      key: PageStorageKey((message, false)),
      title: _buildStepStatus(
        thinking ? '思考中' : '推理过程',
        thinking: thinking && !nested,
      ),
      children: [
        if (message.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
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
                    fontWeight: active ? FontWeight.w500 : FontWeight.w400,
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
    IconData icon = LucideIcons.brain,
  }) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final text = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.muted.copyWith(
        fontSize: FoxyFontSize.small,
        color: colors.mutedForeground,
      ),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxySpacing.xs,
      children: [
        if (thinking)
          const FoxyLoadingIndicator(size: 14, strokeWidth: 1.5)
        else
          Icon(icon, size: FoxyIconSize.sm, color: colors.mutedForeground),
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
    if (text.startsWith(_toolCallPrefix)) {
      final argumentsStart = text.indexOf(' ', _toolCallPrefix.length);
      label = argumentsStart == -1 ? text : text.substring(0, argumentsStart);
      details = argumentsStart == -1
          ? '未记录参数'
          : text.substring(argumentsStart + 1);
    } else if (text.startsWith(_toolFailurePrefix)) {
      label = '工具失败';
      details = text.substring(_toolFailurePrefix.length);
    } else {
      return _buildMessage(message);
    }

    return _AgentStepAccordion(
      key: PageStorageKey(message),
      title: _buildStepStatus(label, thinking: false, icon: LucideIcons.wrench),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: SelectionArea(
            child: Text(
              details,
              style: ShadTheme.of(context).textTheme.muted
                  .copyWith(fontSize: FoxyFontSize.small),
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
      if (!mounted || !_followingBottom.value || !scrollController.hasClients) {
        return;
      }
      final position = scrollController.position;
      if (position.extentAfter <= 1) return;
      _programmaticScroll = true;
      try {
        position.jumpTo(position.maxScrollExtent);
      } finally {
        _programmaticScroll = false;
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
}

class _AgentStepAccordion extends StatefulWidget {
  final Widget title;
  final List<Widget> children;
  final double? maxHeight;

  const _AgentStepAccordion({
    required super.key,
    required this.title,
    required this.children,
    this.maxHeight,
  });

  @override
  State<_AgentStepAccordion> createState() => _AgentStepAccordionState();
}

class _AgentStepAccordionState extends State<_AgentStepAccordion> {
  late final ShadAccordionController<bool> _controller;
  ScrollController? _contentScrollController;

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: widget.children,
      ),
    );
    final maxHeight = widget.maxHeight;
    final accordion = ShadAccordion<bool>(
      controller: _controller,
      children: [
        ShadAccordionItem<bool>(
          value: true,
          title: widget.title,
          padding: const EdgeInsets.symmetric(vertical: 8),
          underlineTitleOnHover: false,
          separator: const SizedBox.shrink(),
          icon: const SizedBox.shrink(),
          effects: maxHeight == null ? null : const [],
          child: maxHeight == null ? content : const SizedBox.shrink(),
        ),
      ],
    );
    if (maxHeight == null) return accordion;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          accordion,
          Flexible(
            child: ValueListenableBuilder(
              valueListenable: _controller,
              builder: (context, expanded, child) => TweenAnimationBuilder(
                tween: Tween<double>(begin: 0, end: expanded.isEmpty ? 0 : 1),
                duration: const Duration(milliseconds: 300),
                curve: const Cubic(0.87, 0, 0.13, 1),
                builder: (context, factor, child) => factor == 0
                    ? const SizedBox.shrink()
                    : ClipRect(
                        child: Align(
                          alignment: Alignment.topCenter,
                          heightFactor: factor,
                          child: child,
                        ),
                      ),
                child: child,
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SingleChildScrollView(
                  primary: false,
                  // The accordion's PageStorageKey stores its expanded state.
                  controller: _contentScrollController ??= ScrollController(
                    keepScrollOffset: false,
                  ),
                  child: content,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _contentScrollController?.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    final expanded = PageStorage.maybeOf(context)?.readState(context) == true;
    _controller = ShadAccordionController<bool>(expanded ? true : null)
      ..addListener(_saveExpanded);
  }

  void _saveExpanded() {
    PageStorage.maybeOf(context)
        ?.writeState(context, _controller.value.isNotEmpty);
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
