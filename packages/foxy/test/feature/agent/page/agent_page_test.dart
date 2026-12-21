import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/foxy_app.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/model/agent_chat_session.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/agent/page/agent_composer.dart';
import 'package:foxy/feature/agent/page/agent_message_widgets.dart';
import 'package:foxy/feature/agent/page/agent_page.dart';
import 'package:foxy/feature/agent/page/ask_agent_action_button.dart';
import 'package:foxy/feature/agent/storage/agent_session_store.dart';
import 'package:foxy/feature/agent/use_case/agent_provider_config_use_case.dart';
import 'package:foxy/feature/agent/use_case/agent_read_only_data_source.dart';
import 'package:foxy/feature/agent/use_case/load_record_context_summary_use_case.dart';
import 'package:foxy/feature/agent/view_model/agent_provider_state_view_model.dart';
import 'package:foxy/feature/agent/view_model/agent_view_model.dart';
import 'package:foxy/shared/ui/common/foxy_markdown.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals.dart';

void main() {
  tearDown(() async => GetIt.instance.reset());

  testWidgets('The empty state stays hidden while restoring a conversation', (
    tester,
  ) async {
    final config = _UnconfiguredAgentConfig();
    final store = _PendingAgentSessionStore();
    final viewModel = AgentViewModel(
      providerState: AgentProviderStateViewModel(
        useCase: AgentProviderConfigUseCase(config),
      ),
      dataSource: AgentReadOnlyDataSource(config),
      sessionStore: store,
    );
    GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

    final emptyState = find.text('配置 AI 模型');
    final message = find.text('历史消息');
    await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
    expect(emptyState, findsNothing);

    await tester.pump();
    expect(find.text('已有会话'), findsOneWidget);
    expect(emptyState, findsNothing);
    expect(message, findsNothing);

    final session = AgentChatSession(id: 'existing', title: '已有会话');
    session.messages.add(
      AgentChatMessage(role: AgentChatRole.user, text: '历史消息'),
    );
    store.loaded.complete(session);
    await tester.pumpAndSettle();

    expect(viewModel.activeSessionId.value, 'existing');
    expect(message, findsOneWidget);
    expect(emptyState, findsNothing);

    await tester.tap(find.text('新建会话'));
    await tester.pumpAndSettle();
    expect(emptyState, findsOneWidget);
  });

  testWidgets('A failed conversation turn appears in the transcript', (
    tester,
  ) async {
    final viewModel = _TestAgentViewModel(ConfigUtil());
    viewModel.messages.value = [
      AgentChatMessage(role: AgentChatRole.user, text: '查一下'),
      AgentChatMessage(role: AgentChatRole.error, text: '本轮未完成：连接中断'),
    ];
    GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

    await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
    await tester.pumpAndSettle();

    expect(find.text('本轮未完成：连接中断'), findsOneWidget);
    expect(find.byType(ShadDialog), findsNothing);
  });

  testWidgets('The composer supports newlines, sending, and stopping', (
    tester,
  ) async {
    final draft = TextEditingController();
    final focusNode = FocusNode();
    final running = ValueNotifier(false);
    addTearDown(draft.dispose);
    addTearDown(focusNode.dispose);
    addTearDown(running.dispose);
    final sent = <String>[];

    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            child: ValueListenableBuilder<bool>(
              valueListenable: running,
              builder: (context, streaming, _) => AgentComposer(
                controller: draft,
                focusNode: focusNode,
                running: streaming,
                configured: true,
                ready: true,
                onSend: () {
                  sent.add(draft.text);
                  draft.clear();
                  running.value = true;
                },
                onStop: () => running.value = false,
                onConfigure: () {},
              ),
            ),
          ),
        ),
      ),
    );

    final input = find.byType(TextField);
    final button = find.byType(ShadButton);

    expect(tester.widget<ShadButton>(button).enabled, isFalse);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(sent, isEmpty);

    await tester.enterText(input, '第一行');
    await tester.pumpAndSettle();
    expect(tester.widget<ShadButton>(button).enabled, isTrue);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    expect(draft.text, '第一行\n');
    expect(sent, isEmpty);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(sent, ['第一行\n']);
    expect(find.bySemanticsLabel('停止'), findsOneWidget);
    expect(tester.widget<TextField>(input).readOnly, isTrue);
    expect(tester.widget<ShadButton>(button).enabled, isTrue);

    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.enterText(input, '再发一条');
    await tester.pumpAndSettle();
    await tester.tap(button);
    expect(sent, ['第一行\n', '再发一条']);
  });

  testWidgets('The composer shows the active model badge and status hint', (
    tester,
  ) async {
    final draft = TextEditingController();
    final focusNode = FocusNode();
    addTearDown(draft.dispose);
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            child: AgentComposer(
              controller: draft,
              focusNode: focusNode,
              running: false,
              configured: true,
              ready: true,
              modelName: 'gpt-5.4-mini',
              onSend: () {},
              onStop: () {},
              onConfigure: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('gpt-5.4-mini'), findsOneWidget);
    expect(find.text('Enter 发送 · Shift+Enter 换行'), findsOneWidget);
  });

  testWidgets(
    'The new-conversation entry shows its shortcut and focuses the draft',
    (tester) async {
      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.activeSessionId.value = 'existing';
      viewModel.sessions.value = [
        AgentChatSessionMeta(
          id: 'existing',
          title: '已有会话',
          updatedAt: DateTime.now(),
        ),
      ];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);
      await tester.pumpWidget(
        ShadApp(
          materialThemeBuilder: (_, theme) =>
              theme.copyWith(platform: TargetPlatform.windows),
          home: const Scaffold(body: AgentPage()),
        ),
      );
      await tester.pumpAndSettle();

      final newSession = find.text('新建会话');
      final shortcut = find.text('Ctrl+N');
      final composer = find.byType(TextField);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('new_session')),
          matching: find.byIcon(LucideIcons.plus),
        ),
        findsOneWidget,
      );
      expect(
        tester.getTopLeft(newSession).dy,
        lessThan(tester.getTopLeft(find.text('已有会话')).dy),
      );
      expect(shortcut, findsNothing);
      final tile = find.byKey(const ValueKey('new_session'));
      final tileHeight = tester.getSize(tile).height;
      final sessionTile = find.byKey(const ValueKey(('tile', 'existing')));
      expect(tileHeight, tester.getSize(sessionTile).height);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(newSession));
      await tester.pumpAndSettle();
      expect(shortcut, findsOneWidget);
      expect(tester.getSize(tile).height, tileHeight);

      await tester.tap(newSession);
      await tester.pumpAndSettle();
      expect(viewModel.activeSessionId.value, isNull);
      expect(viewModel.sessions.value.single.id, 'existing');
      expect(tester.widget<TextField>(composer).focusNode!.hasFocus, isTrue);

      await tester.enterText(composer, '尚未发送的草稿');
      await tester.tap(newSession);
      await tester.pumpAndSettle();
      expect(viewModel.draftController.collect(), '尚未发送的草稿');

      viewModel.activeSessionId.value = 'existing';
      await tester.pump();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pumpAndSettle();
      expect(viewModel.activeSessionId.value, isNull);
      expect(tester.widget<TextField>(composer).focusNode!.hasFocus, isTrue);
    },
  );

  testWidgets(
    'Conversation title rows show progress and delete via right-click context menu',
    (tester) async {
      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.sessions.value = [
        AgentChatSessionMeta(
          id: 'session',
          title: '已有会话',
          updatedAt: DateTime.now(),
        ),
      ];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);
      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          materialThemeBuilder: FoxyTheme.materialTheme,
          navigatorKey: FoxyRouter.router.navigatorKey,
          home: const Scaffold(body: AgentPage()),
        ),
      );
      await tester.pumpAndSettle();

      final title = find.text('已有会话');
      final trash = find.byIcon(LucideIcons.trash);
      expect(trash, findsNothing);

      // Hovering no longer reveals an inline delete button.
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(title));
      await tester.pumpAndSettle();
      expect(trash, findsNothing);

      // Running sessions show progress and disable the delete menu item.
      final sessionTile = find.byKey(const ValueKey('session'));
      final progress = find.descendant(
        of: sessionTile,
        matching: find.byType(FoxyLoadingIndicator),
      );
      viewModel.runningIds.value = {'session'};
      await tester.pump();
      expect(progress, findsOneWidget);

      await tester.tap(title, buttons: kSecondaryMouseButton);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      final deleteMenuItem = find.byType(ShadContextMenuItem);
      expect(deleteMenuItem, findsOneWidget);
      expect(
        tester.widget<ShadContextMenuItem>(deleteMenuItem).enabled,
        isFalse,
      );
      expect(viewModel.activeSessionId.value, isNull);
      FoxyContextMenu.dismiss();
      await tester.pump();

      // Idle sessions allow deleting via the destructive context menu item.
      viewModel.runningIds.value = {};
      await tester.pumpAndSettle();
      expect(progress, findsNothing);

      final destructiveColor = FoxyTheme.colorsOf(tester.element(title))
          .destructive;
      await tester.tap(title, buttons: kSecondaryMouseButton);
      await tester.pumpAndSettle();
      expect(trash, findsOneWidget);
      expect(find.text('删除'), findsOneWidget);
      expect(
        tester.widget<Text>(find.text('删除')).style?.color,
        destructiveColor,
      );
      expect(
        tester.widget<ShadContextMenuItem>(deleteMenuItem).enabled,
        isTrue,
      );

      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      expect(find.text('删除会话'), findsOneWidget);
      expect(viewModel.activeSessionId.value, isNull);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(viewModel.deletedIds, isEmpty);

      // Left-clicking still selects the session without opening a dialog.
      await tester.tap(title);
      await tester.pumpAndSettle();
      expect(viewModel.activeSessionId.value, 'session');
      expect(find.text('删除会话'), findsNothing);

      // Confirming deletion removes the session.
      await tester.tap(title, buttons: kSecondaryMouseButton);
      await tester.pumpAndSettle();
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      expect(viewModel.deletedIds, ['session']);
      expect(title, findsNothing);
    },
  );

  testWidgets(
    'Scrolling back pauses auto-scroll and returning to the bottom resumes it',
    (tester) async {
      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.messages.value = [
        for (var index = 0; index < 30; index++)
          AgentChatMessage(
            role: AgentChatRole.user,
            text: List.filled(index % 4 + 1, '历史消息 $index').join('\n'),
          ),
      ];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);
      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
      await tester.pumpAndSettle();

      final list = find.byWidgetPredicate(
        (widget) => widget is ListView && widget.controller != null,
      );
      final position = tester.widget<ListView>(list).controller!.position;
      expect(position.extentAfter, lessThanOrEqualTo(1));
      await tester.drag(list, const Offset(0, 180));
      await tester.pumpAndSettle();
      final readingOffset = position.pixels;
      final jump = find.bySemanticsLabel('回到底部');
      expect(jump, findsOneWidget);

      viewModel.messages.value = [
        ...viewModel.messages.value,
        AgentChatMessage(role: AgentChatRole.assistant, text: '流式新消息'),
      ];
      await tester.pumpAndSettle();
      expect(position.pixels, closeTo(readingOffset, 1));

      await tester.tap(jump);
      await tester.pumpAndSettle();
      expect(jump, findsNothing);
      expect(position.extentAfter, lessThanOrEqualTo(1));

      viewModel.messages.value = [
        ...viewModel.messages.value,
        AgentChatMessage(role: AgentChatRole.assistant, text: '继续输出'),
      ];
      await tester.pumpAndSettle();
      expect(position.extentAfter, lessThanOrEqualTo(1));
    },
  );

  testWidgets(
    'Switching from a long session to a shorter session resets scroll state without out-of-range rebound',
    (tester) async {
      final viewModel = _TestAgentViewModel(ConfigUtil());
      final longMessages = [
        for (var index = 0; index < 40; index++)
          AgentChatMessage(
            role: AgentChatRole.user,
            text: List.filled(index % 4 + 1, '长会话消息 $index').join('\n'),
          ),
      ];
      final shortMessages = [
        AgentChatMessage(role: AgentChatRole.user, text: '短会话提问'),
        AgentChatMessage(role: AgentChatRole.assistant, text: '短会话回复'),
      ];
      viewModel.activeSessionId.value = 'long-session';
      viewModel.messages.value = longMessages;
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

      await tester.pumpWidget(
        const ShadApp(
          scrollBehavior: FoxyScrollBehavior(),
          home: Scaffold(body: AgentPage()),
        ),
      );
      await tester.pumpAndSettle();

      final list = find.byWidgetPredicate(
        (widget) => widget is ListView && widget.controller != null,
      );
      final longPosition = tester.widget<ListView>(list).controller!.position;
      expect(longPosition.pixels, greaterThan(500));

      // Switch to a much shorter session and check the very first frame.
      viewModel.activeSessionId.value = 'short-session';
      viewModel.messages.value = shortMessages;
      await tester.pump();

      final shortPosition = tester.widget<ListView>(list).controller!.position;
      expect(shortPosition, isNot(same(longPosition)));
      expect(shortPosition.outOfRange, isFalse);
      expect(shortPosition.pixels, 0);

      await tester.pumpAndSettle();
      expect(shortPosition.outOfRange, isFalse);
      expect(find.text('短会话回复', findRichText: true), findsOneWidget);
    },
  );

  testWidgets(
    'Opening a long session hides intermediate scroll frames until settled at the bottom',
    (tester) async {
      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.ready.value = false;
      viewModel.activeSessionId.value = 'long-session';
      viewModel.messages.value = [
        for (var i = 0; i < 15; i++) ...[
          AgentChatMessage(role: AgentChatRole.user, text: '提问 $i'),
          AgentChatMessage(
            role: AgentChatRole.assistant,
            text: List.filled(i < 5 ? 1 : 8, '较长的回复内容 $i').join('\n\n'),
          ),
        ],
      ];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

      await tester.pumpWidget(
        const ShadApp(
          scrollBehavior: FoxyScrollBehavior(),
          home: Scaffold(body: AgentPage()),
        ),
      );
      viewModel.ready.value = true;
      await tester.pump();

      final list = find.byWidgetPredicate(
        (widget) => widget is ListView && widget.controller != null,
      );
      final opacityFinder = find.ancestor(
        of: list,
        matching: find.byType(Opacity),
      );
      expect(tester.widget<Opacity>(opacityFinder).opacity, 0);

      await tester.pumpAndSettle();
      expect(tester.widget<Opacity>(opacityFinder).opacity, 1);
      final position = tester.widget<ListView>(list).controller!.position;
      expect(position.extentAfter, lessThanOrEqualTo(1));
    },
  );

  testWidgets(
    'Reasoning starts collapsed, streams when expanded, and stops showing activity when complete',
    (tester) async {
      final reasoning = AgentChatMessage(
        role: AgentChatRole.reasoning,
        text: '检查表结构',
      );
      final viewModel = _TestAgentViewModel(ConfigUtil())
        ..activeReasoning = reasoning;
      viewModel.messages.value = [reasoning];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
      await tester.pump();

      final thinking = find.text('思考中');
      final details = find.text('检查表结构', findRichText: true);
      expect(thinking, findsOneWidget);
      final titleColor = FoxyTheme.colorsOf(tester.element(thinking))
          .mutedForeground;
      expect(tester.widget<Text>(thinking).style?.color, titleColor);
      expect(find.byIcon(LucideIcons.chevronDown), findsNothing);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.byIcon(LucideIcons.brain), findsNothing);
      expect(find.byIcon(LucideIcons.chevronRight), findsOneWidget);
      expect(
        find.ancestor(of: thinking, matching: find.byType(ShaderMask)),
        findsOneWidget,
      );
      expect(details, findsNothing);

      await tester.tap(thinking);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(details, findsOneWidget);

      reasoning.text += '，再查找记录';
      viewModel.messages.value = [reasoning];
      await tester.pump();
      final updatedDetails = find.text('检查表结构，再查找记录', findRichText: true);
      expect(updatedDetails, findsOneWidget);

      await tester.tap(thinking);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(updatedDetails, findsNothing);
      expect(
        find.ancestor(of: thinking, matching: find.byType(ShaderMask)),
        findsOneWidget,
      );

      viewModel.activeReasoning = null;
      viewModel.messages.value = [reasoning];
      await tester.pumpAndSettle();
      final completed = find.text('已思考');
      expect(completed, findsOneWidget);
      expect(tester.widget<Text>(completed).style?.color, titleColor);
      expect(
        find.ancestor(of: completed, matching: find.byType(ShaderMask)),
        findsNothing,
      );
      await tester.tap(completed);
      await tester.pumpAndSettle();
      expect(updatedDetails, findsOneWidget);
    },
  );

  testWidgets(
    'A tool keeps long arguments on one line and formats JSON when the result arrives',
    (tester) async {
      final call = AgentChatMessage(
        role: AgentChatRole.tool,
        text: '调用 query_rows {"table":"${'creature' * 20}"}',
      );
      final viewModel = _TestAgentViewModel(ConfigUtil())..activeTool = call;
      viewModel.messages.value = [call];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);
      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
      await tester.pump();

      final title = tester.widget<Text>(find.text(call.text));
      expect(title.maxLines, 1);
      expect(title.overflow, TextOverflow.ellipsis);
      await tester.tap(find.text(call.text));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('工具执行中'), findsOneWidget);

      viewModel.activeTool = null;
      const raw = '{"rows":[{"id":2}]}';
      call.toolResult = (output: raw, isError: false);
      viewModel.messages.value = [call];
      await tester.pumpAndSettle();
      expect(find.text('工具执行中'), findsNothing);
      final formatted = find.text(
        '{\n  "rows": [\n    {\n      "id": 2\n    }\n  ]\n}',
      );
      expect(formatted, findsOneWidget);
      expect(call.toolResult!.output, raw);
      await tester.tap(find.text(call.text));
      await tester.pumpAndSettle();
      expect(formatted, findsNothing);
      expect(find.text(call.text), findsOneWidget);
    },
  );

  testWidgets(
    'Adjacent steps expand independently within a group and message text starts a new group',
    (tester) async {
      final firstReasoning = AgentChatMessage(
        role: AgentChatRole.reasoning,
        text: '先检查表结构',
      );
      const arguments = '{"query":"creature"}';
      final call = AgentChatMessage(
        role: AgentChatRole.tool,
        text: '调用 list_tables $arguments',
        toolResult: (output: '["creature_template"]', isError: false),
      );
      final nextReasoning = AgentChatMessage(
        role: AgentChatRole.reasoning,
        text: '再核对结果',
      );
      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.messages.value = [firstReasoning];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);
      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));

      final firstDetail = find.text(firstReasoning.text, findRichText: true);
      await tester.tap(find.text('已思考'));
      await tester.pumpAndSettle();
      expect(firstDetail, findsOneWidget);

      viewModel.messages.value = [firstReasoning, call];
      await tester.pumpAndSettle();
      final group = find.text('已思考 · 工具调用（1 次）');
      final callTitle = find.text(call.text);
      final callDetail = find.text('[\n  "creature_template"\n]');
      expect(group, findsOneWidget);
      expect(firstDetail, findsNothing);
      expect(callTitle, findsNothing);

      await tester.tap(group);
      await tester.pumpAndSettle();
      expect(find.text('已思考'), findsOneWidget);
      expect(callTitle, findsOneWidget);
      expect(firstDetail, findsNothing);
      expect(callDetail, findsNothing);

      await tester.tap(find.text('已思考'));
      await tester.pumpAndSettle();
      expect(firstDetail, findsOneWidget);
      expect(callDetail, findsNothing);

      await tester.tap(callTitle);
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(firstDetail).dy,
        lessThan(tester.getTopLeft(callDetail).dy),
      );
      await tester.tap(callTitle);
      await tester.pumpAndSettle();
      expect(firstDetail, findsOneWidget);
      expect(callDetail, findsNothing);

      viewModel.activeReasoning = nextReasoning;
      viewModel.messages.value = [firstReasoning, call, nextReasoning];
      await tester.pump();
      final thinkingGroup = find.text('思考中 · 工具调用（1 次）');
      expect(thinkingGroup, findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(
        find.ancestor(of: thinkingGroup, matching: find.byType(ShaderMask)),
        findsOneWidget,
      );
      expect(firstDetail, findsOneWidget);
      final nextDetail = find.text(nextReasoning.text, findRichText: true);
      expect(nextDetail, findsNothing);
      await tester.tap(find.text('思考中'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        tester.getTopLeft(callTitle).dy,
        lessThan(tester.getTopLeft(nextDetail).dy),
      );

      const separateCall = '调用 query_rows';
      viewModel.activeReasoning = null;
      viewModel.messages.value = [
        ...viewModel.messages.value,
        AgentChatMessage(role: AgentChatRole.assistant, text: '已确认表结构。'),
        AgentChatMessage(role: AgentChatRole.tool, text: separateCall),
      ];
      await tester.pumpAndSettle();
      await tester.tap(group);
      await tester.pumpAndSettle();
      expect(nextDetail, findsNothing);
      expect(find.text(separateCall), findsOneWidget);

      await tester.tap(group);
      await tester.pumpAndSettle();
      expect(firstDetail, findsOneWidget);
      expect(callDetail, findsNothing);
      expect(nextDetail, findsOneWidget);
    },
  );

  testWidgets(
    'Consecutive tool calls can collapse and retain expansion while new calls stream in',
    (tester) async {
      AgentChatMessage tool(String text) =>
          AgentChatMessage(role: AgentChatRole.tool, text: text);

      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.messages.value = [
        tool('调用 inspect_schema'),
        tool('工具失败：缺少列'),
        AgentChatMessage(role: AgentChatRole.assistant, text: '继续检查'),
        tool('调用 list_tables')
          ..toolResult = (output: '{"incomplete":', isError: false),
        tool('调用 query_rows {"id":1}')
          ..toolResult = (output: '请求超时', isError: true),
      ];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
      await tester.pumpAndSettle();

      final group = find.text('工具调用（2 次，1 次失败）');
      final firstCall = find.text('调用 list_tables');
      final secondCall = find.text('调用 query_rows {"id":1}');
      final groupFailure = find.text('请求超时');
      expect(find.text('调用 inspect_schema'), findsOneWidget);
      expect(find.text('工具失败：缺少列'), findsOneWidget);
      expect(group, findsOneWidget);
      expect(firstCall, findsNothing);
      expect(groupFailure, findsNothing);

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(group));
      await tester.pumpAndSettle();

      final frame = find.ancestor(
        of: group,
        matching: find.byType(AgentStepDisclosure),
      );
      expect(
        find.descendant(of: frame, matching: find.byType(DecoratedBox)),
        findsNothing,
      );
      expect(
        tester.getTopLeft(group) - tester.getTopLeft(frame),
        const Offset(0, FoxyTheme.spacingXs),
      );
      expect(
        tester.getSize(frame).height,
        tester.getSize(group).height + 2 * FoxyTheme.spacingXs,
      );
      await tester.tap(
        find.descendant(
          of: frame,
          matching: find.byIcon(LucideIcons.chevronRight),
        ),
      );
      await tester.pumpAndSettle();
      expect(firstCall, findsOneWidget);
      expect(secondCall, findsOneWidget);
      expect(find.text('工具失败'), findsNothing);
      expect(find.byIcon(LucideIcons.wrench), findsNothing);
      expect(find.byIcon(LucideIcons.circleAlert), findsNothing);
      expect(tester.getTopLeft(firstCall).dx, tester.getTopLeft(group).dx);
      await tester.tap(firstCall);
      await tester.pumpAndSettle();
      expect(find.text('{"incomplete":'), findsOneWidget);
      expect(groupFailure, findsNothing);
      await tester.tap(secondCall);
      await tester.pumpAndSettle();
      expect(groupFailure, findsOneWidget);
      expect(
        tester.getTopLeft(firstCall).dy,
        lessThan(tester.getTopLeft(secondCall).dy),
      );

      final thirdCall = tool('调用 describe_table');
      viewModel.messages.value = [...viewModel.messages.value, thirdCall];
      await tester.pumpAndSettle();

      final updatedGroup = find.text('工具调用（3 次，1 次失败）');
      expect(updatedGroup, findsOneWidget);
      expect(find.text(thirdCall.text), findsOneWidget);

      await tester.tap(updatedGroup);
      await tester.pumpAndSettle();
      expect(firstCall, findsNothing);
      expect(groupFailure, findsNothing);
      expect(find.text(thirdCall.text), findsNothing);
    },
  );

  testWidgets(
    'A group of 70 tool calls has a bounded height and scrolls internally',
    (tester) async {
      final viewModel = _TestAgentViewModel(ConfigUtil());
      final output = List.filled(40, '查询结果').join('\n');
      viewModel.messages.value = [
        AgentChatMessage(
          role: AgentChatRole.tool,
          text: '调用 query_rows_1 {"id":1}',
          toolResult: (output: output, isError: false),
        ),
        for (var index = 2; index <= 70; index++)
          AgentChatMessage(
            role: AgentChatRole.tool,
            text: '调用 query_rows_$index',
          ),
        AgentChatMessage(role: AgentChatRole.assistant, text: '查询完成'),
      ];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);
      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));

      final group = find.text('工具调用（70 次）');
      final groupFrame = find.byKey(
        ValueKey((viewModel.messages.value.first, true)),
      );
      expect(tester.getSize(groupFrame).height, lessThan(320));
      await tester.tap(group);
      await tester.pumpAndSettle();
      expect(tester.getSize(groupFrame).height, 320);

      final firstCall = find.text('调用 query_rows_1 {"id":1}');
      final lastCall = find.text('调用 query_rows_70');
      final reply = find.text('查询完成', findRichText: true);
      expect(firstCall.hitTestable(), findsOneWidget);
      expect(lastCall.hitTestable(), findsNothing);
      expect(reply.hitTestable(), findsOneWidget);
      await tester.tap(firstCall);
      await tester.pumpAndSettle();

      final details = find.text(output);
      expect(tester.getSize(details).height, greaterThan(320));
      expect(tester.getSize(groupFrame).height, 320);
      expect(
        find.ancestor(of: details, matching: find.byType(Scrollable)),
        findsNWidgets(2),
      );

      final content = find.ancestor(
        of: firstCall,
        matching: find.byType(SingleChildScrollView),
      );
      final groupOffset = tester.getTopLeft(group);
      final replyOffset = tester.getTopLeft(reply);
      final scrollExtent = tester
          .widget<SingleChildScrollView>(content)
          .controller!
          .position
          .maxScrollExtent;
      final mouse = TestPointer(1, PointerDeviceKind.mouse)
        ..hover(tester.getCenter(content));
      await tester.sendEventToBinding(mouse.scroll(Offset(0, scrollExtent)));
      await tester.pumpAndSettle();

      expect(lastCall.hitTestable(), findsOneWidget);
      expect(tester.getTopLeft(group), groupOffset);
      expect(tester.getTopLeft(reply), replyOffset);
    },
  );

  testWidgets(
    'Expanding reasoning with a scrollable code block does not collide with PageStorage scroll offsets',
    (tester) async {
      final reasoning = AgentChatMessage(
        role: AgentChatRole.reasoning,
        text: '先验证查询：\n```sql\nSELECT entry, name FROM creature_template LIMIT 10\n```',
      );
      final call = AgentChatMessage(
        role: AgentChatRole.tool,
        text: '调用 query_sql {"sql":"SELECT 1"}',
      );
      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.messages.value = [reasoning, call];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
      await tester.pumpAndSettle();

      await tester.tap(find.text('已思考 · 工具调用（1 次）'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('已思考'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(
        find.textContaining(
          'SELECT entry, name FROM creature_template',
          findRichText: true,
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets('Displays reasoning duration when at least one second elapsed', (
    tester,
  ) async {
    final viewModel = _TestAgentViewModel(ConfigUtil());
    viewModel.messages.value = [
      AgentChatMessage(
        role: AgentChatRole.reasoning,
        text: '第一次思考',
        durationMs: 2400,
      ),
      AgentChatMessage(role: AgentChatRole.tool, text: '调用 list_tables {}'),
      AgentChatMessage(
        role: AgentChatRole.reasoning,
        text: '第二次思考',
        durationMs: 3600,
      ),
      AgentChatMessage(role: AgentChatRole.assistant, text: '查询完成'),
      AgentChatMessage(
        role: AgentChatRole.reasoning,
        text: '极快思考',
        durationMs: 400,
      ),
    ];
    GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

    await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
    await tester.pumpAndSettle();

    expect(find.text('已思考 6 秒 · 工具调用（1 次）'), findsOneWidget);
    expect(find.text('已思考'), findsOneWidget);

    await tester.tap(find.text('已思考 6 秒 · 工具调用（1 次）'));
    await tester.pumpAndSettle();
    expect(find.text('已思考 2 秒'), findsOneWidget);
    expect(find.text('已思考 4 秒'), findsOneWidget);
  });

  testWidgets('Assistant replies reveal a copy button on hover and copy text', (
    tester,
  ) async {
    String? copiedText;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            copiedText =
                (call.arguments as Map<Object?, Object?>)['text'] as String?;
          }
          return null;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null),
    );

    final viewModel = _TestAgentViewModel(ConfigUtil());
    viewModel.messages.value = [
      AgentChatMessage(role: AgentChatRole.user, text: '查一下'),
      AgentChatMessage(role: AgentChatRole.assistant, text: '我先查一下表结构。'),
      AgentChatMessage(role: AgentChatRole.tool, text: '调用 list_tables {}'),
      AgentChatMessage(role: AgentChatRole.assistant, text: '共找到 42 条记录。'),
    ];
    GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

    await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
    await tester.pumpAndSettle();

    final reply = find.text('共找到 42 条记录。', findRichText: true);
    final copyIcon = find.byIcon(LucideIcons.copy);
    expect(copyIcon, findsOneWidget);
    expect(
      tester
          .widget<AnimatedOpacity>(
            find.ancestor(of: copyIcon, matching: find.byType(AnimatedOpacity)),
          )
          .opacity,
      0,
    );

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(tester.getCenter(reply));
    await tester.pumpAndSettle();

    final copyButton = find.bySemanticsLabel('复制回复');
    expect(copyButton, findsOneWidget);
    expect(
      tester
          .widget<AnimatedOpacity>(
            find.ancestor(of: copyIcon, matching: find.byType(AnimatedOpacity)),
          )
          .opacity,
      1,
    );

    await tester.tap(copyButton);
    await tester.pump();
    expect(copiedText, '共找到 42 条记录。');
    expect(find.byIcon(LucideIcons.check), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(copyIcon, findsOneWidget);
  });

  testWidgets('Workspace adapts composer width to window size', (tester) async {
    final viewModel = _TestAgentViewModel(ConfigUtil());
    GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    // Narrow window: 240px sidebar + 24px min horizontal padding.
    tester.view.physicalSize = const Size(800, 700);
    await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
    await tester.pumpAndSettle();

    final narrowComposerWidth = tester
        .getSize(find.byType(AgentComposer))
        .width;
    expect(narrowComposerWidth, closeTo(800 - 240 - 1 - 48, 1));

    // Wide window: 240px sidebar + workspace content capped at 840px.
    tester.view.physicalSize = const Size(1800, 900);
    await tester.pumpAndSettle();

    final wideComposerWidth = tester.getSize(find.byType(AgentComposer)).width;
    expect(wideComposerWidth, closeTo(840, 1));
  });

  testWidgets(
    'Clicking foxy:// entity, module, and settings links in replies routes through RouterFacade',
    (tester) async {
      final routerFacade = RouterFacade();
      routerFacade.navigateToMenu(RouterMenu.agent);
      GetIt.instance.registerSingleton<RouterFacade>(routerFacade);
      GetIt.instance.registerSingleton<RouteResolver>(const RouteResolver());

      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.messages.value = [
        AgentChatMessage(
          role: AgentChatRole.user,
          text: '查看雷霆之怒',
          contextLabel: '物品模板 #19019 · 雷霆之怒',
        ),
        AgentChatMessage(
          role: AgentChatRole.assistant,
          text:
              '[雷霆之怒 #19019](foxy://item_template/19019)\n\n'
              '[数据工具](foxy://setting/data)\n\n'
              '`[法术列表](foxy://spell)`',
        ),
      ];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
      await tester.pumpAndSettle();

      // User message displays its persisted record context label.
      expect(find.text('物品模板 #19019 · 雷霆之怒'), findsOneWidget);

      // Entity detail link pushes onto the navigation stack from Agent.
      await tester.tap(find.text('雷霆之怒 #19019', findRichText: true));
      await tester.pumpAndSettle();
      expect(routerFacade.path.value.length, 3);
      expect(
        routerFacade.path.value.last.route,
        ItemTemplateDetailRoute(itemTemplateKey: 19019),
      );

      // Settings section link navigates directly to that section.
      await tester.tap(find.text('数据工具', findRichText: true));
      await tester.pumpAndSettle();
      expect(routerFacade.activeMenu, RouterMenu.setting);
      expect(
        routerFacade.path.value.last.route,
        SettingRoute(initialSection: SettingSection.data),
      );

      // Module list link navigates to that module.
      await tester.tap(find.text('法术列表', findRichText: true));
      await tester.pumpAndSettle();
      expect(routerFacade.path.value.last.menu, RouterMenu.spell);
    },
  );

  testWidgets(
    'AgentPage mounts and updates clearable record context chips above the composer',
    (tester) async {
      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.activeSessionId.value = 'existing';
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

      const firstContext = AgentRecordContext(
        table: 'item_template',
        tableLabel: '物品模板',
        recordKey: '#19019',
        recordName: '雷霆之怒',
        keyValues: {'entry': 19019},
        summaryFields: {'Quality': '5', 'ItemLevel': '80'},
      );
      const secondContext = AgentRecordContext(
        table: 'smart_scripts',
        tableLabel: '内建脚本',
        recordKey: '#10184:0',
        keyValues: {'entryorguid': 10184, 'source_type': 0, 'id': 0, 'link': 0},
      );

      await tester.pumpWidget(
        const ShadApp(
          home: Scaffold(
            body: AgentPage(
              initialRecordContext: firstContext,
              contextLaunchToken: 1,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(viewModel.activeSessionId.value, isNull);
      expect(find.text('当前记录'), findsOneWidget);
      expect(find.textContaining('物品模板 #19019 · 雷霆之怒'), findsOneWidget);
      expect(find.textContaining('Quality=5'), findsOneWidget);

      // Context bar stretches to the exact width of the composer card.
      final composerWidth = tester.getSize(find.byType(AgentComposer)).width;
      final contextBarWidth = tester
          .getSize(
            find
                .ancestor(
                  of: find.text('当前记录'),
                  matching: find.byType(Container),
                )
                .first,
          )
          .width;
      expect(contextBarWidth, closeTo(composerWidth, 1));

      // Clearing the chip removes the attached context.
      await tester.tap(find.bySemanticsLabel('清除记录上下文'));
      await tester.pumpAndSettle();
      expect(viewModel.attachedContext.value, isNull);
      expect(find.text('当前记录'), findsNothing);

      // Updating AgentPage with a new launch token starts a fresh context session.
      await tester.pumpWidget(
        const ShadApp(
          home: Scaffold(
            body: AgentPage(
              initialRecordContext: secondContext,
              contextLaunchToken: 2,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('当前记录'), findsOneWidget);
      expect(find.text('内建脚本 #10184:0'), findsOneWidget);
    },
  );

  testWidgets('AskAgentActionButton opens Lorekeeper with record context', (
    tester,
  ) async {
    final routerFacade = RouterFacade();
    const recordContext = AgentRecordContext(
      table: 'creature_template',
      tableLabel: '生物模板',
      recordKey: '#10184',
      recordName: '奥妮克希亚',
      keyValues: {'entry': 10184},
    );

    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(
          body: AskAgentActionButton(
            recordContext: recordContext,
            routerFacade: routerFacade,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final expectedTooltip = FoxyShortcut.askAgent.label;

    expect(find.byType(ShadTooltip), findsOneWidget);
    expect(find.byIcon(LucideIcons.astroid), findsOneWidget);
    expect(find.text(expectedTooltip), findsNothing);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.byIcon(LucideIcons.astroid)));
    await tester.pumpAndSettle();
    expect(find.text(expectedTooltip), findsOneWidget);

    await tester.tap(find.byIcon(LucideIcons.astroid));
    await tester.pumpAndSettle();

    expect(routerFacade.activeMenu, RouterMenu.agent);
    final args = routerFacade.path.value.last.route.args as AgentRouteArgs;
    expect(args.initialRecordContext, recordContext);
  });

  test('FoxyMarkdown.normalizeFoxyLinks unwraps inline backtick links but preserves fenced code blocks', () {
    const source =
        '查看 `[生物击杀掉落](foxy://creature_loot_template)` 和 `creature_template`。\n'
        '```markdown\n'
        '`[保持原样](foxy://item_template/1)`\n'
        '```';
    expect(
      FoxyMarkdown.normalizeFoxyLinks(source),
      '查看 [生物击杀掉落](foxy://creature_loot_template) 和 `creature_template`。\n'
      '```markdown\n'
      '`[保持原样](foxy://item_template/1)`\n'
      '```',
    );
  });
}

class _PendingAgentSessionStore extends AgentSessionStore {
  final loaded = Completer<AgentChatSession?>();

  @override
  Future<List<AgentChatSessionMeta>> list() async => [
    AgentChatSessionMeta(
      id: 'existing',
      title: '已有会话',
      updatedAt: DateTime.now(),
    ),
  ];

  @override
  Future<AgentChatSession?> load(String id) => loaded.future;
}

class _TestAgentViewModel extends AgentViewModel {
  AgentChatMessage? activeReasoning;
  AgentChatMessage? activeTool;
  final runningIds = signal(<String>{});
  final deletedIds = <String>[];

  _TestAgentViewModel(ConfigUtil configUtil)
    : super(
        providerState: AgentProviderStateViewModel(
          useCase: AgentProviderConfigUseCase(configUtil),
        ),
        dataSource: AgentReadOnlyDataSource(configUtil),
        recordSummaryLoader: LoadRecordContextSummaryUseCase.custom(
          getCatalog: () async => const TableCatalog([]),
          query: (_, [_ = const []]) async => const [],
        ),
        sessionStore: AgentSessionStore(),
      ) {
    ready.value = true;
  }

  @override
  Iterable<String> get runningSessionIds => runningIds.value;

  @override
  Future<void> deleteSession(String id) async {
    deletedIds.add(id);
    sessions.value = sessions.value.where((meta) => meta.id != id).toList();
    if (activeSessionId.value == id) {
      startNewSession();
    }
  }

  @override
  Future<void> initSignals() async {}

  @override
  bool isReasoningInProgress(AgentChatMessage message) =>
      identical(activeReasoning, message);

  @override
  bool isToolInProgress(AgentChatMessage message) =>
      identical(activeTool, message);

  @override
  Future<void> selectSession(String id) async => activeSessionId.value = id;
}

class _UnconfiguredAgentConfig extends ConfigUtil {
  @override
  Future<Map<String, dynamic>> load() async => {};
}
