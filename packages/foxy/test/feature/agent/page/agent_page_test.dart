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
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals.dart';

void main() {
  tearDown(() async => GetIt.instance.reset());

  Finder iconWithoutTooltip(String label) => find.byWidgetPredicate(
    (widget) =>
        widget is FoxyIconButton &&
        widget.semanticLabel == label &&
        widget.tooltip == null,
  );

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
    final unconfiguredComposerHint = find.text('尚未配置模型服务商');
    final configureButton = find.widgetWithText(ShadButton, '前往设置');
    final message = find.text('历史消息');
    await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
    expect(emptyState, findsNothing);
    expect(unconfiguredComposerHint, findsNothing);
    expect(configureButton, findsNothing);
    expect(find.byType(FoxyLoadingIndicator), findsNWidgets(2));
    expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);

    await tester.pump();
    expect(find.text('已有会话'), findsOneWidget);
    expect(emptyState, findsNothing);
    expect(unconfiguredComposerHint, findsNothing);
    expect(configureButton, findsNothing);

    final session = AgentChatSession(id: 'existing', title: '已有会话');
    session.messages.add(
      AgentChatMessage(role: AgentChatRole.user, text: '历史消息'),
    );
    store.loaded.complete(session);
    await tester.pumpAndSettle();

    expect(viewModel.activeSessionId.value, 'existing');
    expect(message, findsOneWidget);

    await tester.tap(find.text('新建会话'));
    await tester.pumpAndSettle();
    expect(emptyState, findsOneWidget);
    expect(unconfiguredComposerHint, findsOneWidget);
    expect(configureButton, findsOneWidget);
  });

  testWidgets(
    'Initial loading transitions to a configured state without flashing unconfigured copy',
    (tester) async {
      final configCompleter = Completer<Map<String, dynamic>>();
      final sessionsCompleter = Completer<List<AgentChatSessionMeta>>();
      final config = _PendingAgentConfig(configCompleter.future);
      final store = _DeferredSessionListStore(sessionsCompleter.future);
      final viewModel = AgentViewModel(
        providerState: AgentProviderStateViewModel(
          useCase: AgentProviderConfigUseCase(config),
        ),
        dataSource: AgentReadOnlyDataSource(config),
        sessionStore: store,
      );
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
      expect(find.byType(FoxyLoadingIndicator), findsNWidgets(2));
      expect(find.text('配置 AI 模型'), findsNothing);
      expect(find.text('尚未配置模型服务商'), findsNothing);
      expect(find.widgetWithText(ShadButton, '前往设置'), findsNothing);
      expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);

      configCompleter.complete({
        'agent_base_url': 'https://example.test/v1',
        'agent_model': 'demo-model',
        'agent_api_key': '',
      });
      sessionsCompleter.complete(const []);
      await tester.pumpAndSettle();

      expect(find.byType(FoxyLoadingIndicator), findsNothing);
      expect(find.text('冒险者，你想了解些什么？'), findsOneWidget);
      expect(find.text('demo-model'), findsOneWidget);
      expect(find.text('配置 AI 模型'), findsNothing);
      expect(find.widgetWithText(ShadButton, '前往设置'), findsNothing);
      final input = find.byType(TextField);
      expect(tester.widget<TextField>(input).enabled, isTrue);
      await tester.enterText(input, '测试输入');
      expect(viewModel.draftController.collect(), '测试输入');
    },
  );

  testWidgets(
    'Unconfigured state disables typing and routes Configure to settings',
    (tester) async {
      final routerFacade = RouterFacade();
      GetIt.instance.registerSingleton<RouterFacade>(routerFacade);
      final viewModel = _TestAgentViewModel(ConfigUtil(), configured: false);
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
      await tester.pumpAndSettle();

      expect(find.text('配置 AI 模型'), findsOneWidget);
      expect(find.text('尚未配置模型服务商'), findsOneWidget);
      final input = find.byType(TextField);
      expect(tester.widget<TextField>(input).enabled, isFalse);

      await tester.tap(input, warnIfMissed: false);
      await tester.enterText(input, '未配置时不能输入');
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();
      expect(viewModel.draftController.collect(), isEmpty);

      await tester.tap(find.widgetWithText(ShadButton, '前往设置'));
      await tester.pumpAndSettle();
      expect(routerFacade.activeMenu, RouterMenu.setting);
      expect(
        routerFacade.path.value.last.route,
        SettingRoute(initialSection: SettingSection.preferences),
      );
    },
  );

  testWidgets(
    'External markdown links show an error when launchUrl returns false or throws',
    (tester) async {
      const channel = MethodChannel('plugins.flutter.io/url_launcher');
      final messenger = tester.binding.defaultBinaryMessenger;
      Object? outcome = false;
      final launchedUrls = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'launch') {
          final args = call.arguments as Map<Object?, Object?>;
          launchedUrls.add(args['url'] as String);
          if (outcome is Exception) throw outcome;
          return outcome;
        }
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.messages.value = [
        AgentChatMessage(
          role: AgentChatRole.assistant,
          text: '[官方文档](https://example.test/docs)',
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

      // Returning false from launchUrl must report a visible error.
      await tester.tap(find.text('官方文档', findRichText: true));
      await tester.pumpAndSettle();
      expect(launchedUrls, ['https://example.test/docs']);
      expect(find.text('无法打开链接：https://example.test/docs'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      // Throwing from launchUrl must also report a visible error.
      outcome = PlatformException(code: 'launch_failed');
      await tester.tap(find.text('官方文档', findRichText: true));
      await tester.pumpAndSettle();
      expect(find.text('无法打开链接：https://example.test/docs'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      // Succeeding shows no error dialog.
      outcome = true;
      await tester.tap(find.text('官方文档', findRichText: true));
      await tester.pumpAndSettle();
      expect(find.text('无法打开链接：https://example.test/docs'), findsNothing);
    },
  );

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

    expect(
      find
          .descendant(
            of: find.byType(AgentPage),
            matching: find.text('本轮未完成：连接中断'),
          )
          .hitTestable(),
      findsOneWidget,
    );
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
                modelName: 'gpt-5.4-mini',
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

    expect(find.text('gpt-5.4-mini'), findsOneWidget);
    expect(iconWithoutTooltip('发送（Enter）'), findsOneWidget);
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
    expect(iconWithoutTooltip('停止'), findsOneWidget);
    expect(find.byIcon(HugeIcons.strokeRoundedStop), findsOneWidget);
    expect(tester.widget<TextField>(input).readOnly, isTrue);
    expect(tester.widget<ShadButton>(button).enabled, isTrue);

    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.enterText(input, '再发一条');
    await tester.pumpAndSettle();
    await tester.tap(button);
    expect(sent, ['第一行\n', '再发一条']);
  });

  testWidgets(
    'The new-conversation entry shows its shortcut and focuses the draft',
    (tester) async {
      final viewModel = _TestAgentViewModel(ConfigUtil(), configured: true);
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
      expect(shortcut, findsNothing);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(newSession));
      await tester.pumpAndSettle();
      expect(shortcut, findsOneWidget);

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

      // Idle sessions allow deleting from the context menu.
      viewModel.runningIds.value = {};
      await tester.pumpAndSettle();
      expect(progress, findsNothing);

      await tester.tap(title, buttons: kSecondaryMouseButton);
      await tester.pumpAndSettle();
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
      expect(iconWithoutTooltip('回到底部'), findsOneWidget);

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
    'Waiting before and after tool calls adds no standalone thinking status',
    (tester) async {
      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.activeSessionId.value = 'session';
      viewModel.runningIds.value = {'session'};
      final question = AgentChatMessage(role: AgentChatRole.user, text: '查一下');
      final reply = AgentChatMessage(role: AgentChatRole.assistant, text: '');
      viewModel.messages.value = [question, reply];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);
      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
      await tester.pump();

      final thinking = find.text('思考中');
      expect(thinking, findsNothing);
      expect(find.text('（无回复）', findRichText: true), findsNothing);

      reply.text = '我来查一下。';
      viewModel.messages.value = [question, reply];
      await tester.pump();
      expect(find.text(reply.text, findRichText: true), findsOneWidget);
      expect(thinking, findsNothing);

      final tool = AgentChatMessage(
        role: AgentChatRole.tool,
        toolCallId: 'call_1',
        text: '调用 query_rows',
        toolResult: (output: '[]', isError: false),
      );
      viewModel.messages.value = [question, reply, tool];
      await tester.pump();
      expect(find.text(tool.text), findsOneWidget);
      expect(thinking, findsNothing);
    },
  );

  testWidgets(
    'Reasoning starts collapsed, streams when expanded, and preserves the final text',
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

      viewModel.activeReasoning = null;
      viewModel.messages.value = [reasoning];
      await tester.pumpAndSettle();
      final completed = find.text('已思考');
      expect(completed, findsOneWidget);
      await tester.tap(completed);
      await tester.pumpAndSettle();
      expect(updatedDetails, findsOneWidget);
    },
  );

  testWidgets(
    'Expanding a running tool shows its formatted JSON when it completes',
    (tester) async {
      final call = AgentChatMessage(
        role: AgentChatRole.tool,
        toolCallId: 'call_1',
        text: '调用 query_rows {"table":"${'creature' * 20}"}',
      );
      final viewModel = _TestAgentViewModel(ConfigUtil())..activeTool = call;
      viewModel.messages.value = [call];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);
      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
      await tester.pump();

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
        toolCallId: 'call_1',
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
      expect(firstDetail, findsNothing);
      expect(callTitle, findsNothing);

      await tester.tap(group);
      await tester.pumpAndSettle();
      expect(firstDetail, findsNothing);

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
        AgentChatMessage(
          role: AgentChatRole.tool,
          toolCallId: 'call_2',
          text: separateCall,
        ),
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
      var nextCallId = 0;
      AgentChatMessage tool(String text, {bool isCall = true}) =>
          AgentChatMessage(
            role: AgentChatRole.tool,
            toolCallId: isCall ? 'call_${++nextCallId}' : null,
            text: text,
          );

      final viewModel = _TestAgentViewModel(ConfigUtil());
      viewModel.messages.value = [
        tool('调用 inspect_schema'),
        tool('工具失败：缺少列', isCall: false),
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
      expect(firstCall, findsNothing);

      await tester.tap(group);
      await tester.pumpAndSettle();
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
      expect(groupFailure, findsOneWidget);
      expect(find.text(thirdCall.text), findsOneWidget);

      await tester.tap(updatedGroup);
      await tester.pumpAndSettle();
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
          toolCallId: 'call_1',
          text: '调用 query_rows_1 {"id":1}',
          toolResult: (output: output, isError: false),
        ),
        for (var index = 2; index <= 70; index++)
          AgentChatMessage(
            role: AgentChatRole.tool,
            toolCallId: 'call_$index',
            text: '调用 query_rows_$index',
          ),
        AgentChatMessage(role: AgentChatRole.assistant, text: '查询完成'),
      ];
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);
      await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));

      final group = find.text('工具调用（70 次）');
      await tester.tap(group);
      await tester.pumpAndSettle();

      final firstCall = find.text('调用 query_rows_1 {"id":1}');
      final lastCall = find.text('调用 query_rows_70');
      final reply = find.text('查询完成', findRichText: true);
      expect(firstCall.hitTestable(), findsOneWidget);
      expect(lastCall.hitTestable(), findsNothing);
      expect(reply.hitTestable(), findsOneWidget);
      await tester.tap(firstCall);
      await tester.pumpAndSettle();

      expect(find.text(output), findsOneWidget);
      expect(reply.hitTestable(), findsOneWidget);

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
        toolCallId: 'call_1',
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
      expect(iconWithoutTooltip('复制代码'), findsOneWidget);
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
      AgentChatMessage(
        role: AgentChatRole.tool,
        toolCallId: 'call_1',
        text: '调用 list_tables {}',
      ),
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
      AgentChatMessage(
        role: AgentChatRole.tool,
        toolCallId: 'call_1',
        text: '调用 list_tables {}',
      ),
      AgentChatMessage(role: AgentChatRole.assistant, text: '共找到 42 条记录。'),
    ];
    GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

    await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
    await tester.pumpAndSettle();

    final reply = find.text('共找到 42 条记录。', findRichText: true);
    final copyButton = iconWithoutTooltip('复制回复');
    expect(copyButton.hitTestable(), findsNothing);

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(tester.getCenter(reply));
    await tester.pumpAndSettle();

    expect(copyButton.hitTestable(), findsOneWidget);
    await tester.tap(copyButton);
    await tester.pump();
    expect(copiedText, '共找到 42 条记录。');
    expect(iconWithoutTooltip('已复制'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(copyButton, findsOneWidget);
  });

  testWidgets('Workspace adapts composer width to window size', (tester) async {
    final viewModel = _TestAgentViewModel(ConfigUtil());
    GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    tester.view.physicalSize = const Size(800, 700);
    await tester.pumpWidget(const ShadApp(home: Scaffold(body: AgentPage())));
    await tester.pumpAndSettle();

    final narrowComposerWidth = tester
        .getSize(find.byType(AgentComposer))
        .width;
    expect(narrowComposerWidth, greaterThan(0));

    tester.view.physicalSize = const Size(1800, 900);
    await tester.pumpAndSettle();

    final wideComposerWidth = tester.getSize(find.byType(AgentComposer)).width;
    expect(wideComposerWidth, greaterThan(narrowComposerWidth));

    tester.view.physicalSize = const Size(2200, 900);
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(AgentComposer)).width, wideComposerWidth);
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
    'attached record labels switch without translating the database name',
    (tester) async {
      final vm = _TestAgentViewModel(ConfigUtil());
      GetIt.instance.registerSingleton<AgentViewModel>(vm);
      final language = ValueNotifier(FoxyTexts.chinese);
      addTearDown(language.dispose);
      await tester.pumpWidget(
        ValueListenableBuilder(
          valueListenable: language,
          builder: (_, texts, child) =>
              FoxyTextScope(texts: texts, child: child!),
          child: const ShadApp(
            home: Scaffold(
              body: AgentPage(
                initialRecordContext: AgentRecordContext(
                  table: 'item_template',
                  tableLabel: FoxyConstMessages.metadataMenuItemTemplateTitle,
                  recordKey: '#19019',
                  recordName: '力量',
                ),
                contextLaunchToken: 1,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('物品模板 #19019 · 力量'), findsOneWidget);
      language.value = FoxyTexts.english;
      await tester.pumpAndSettle();
      expect(find.textContaining('Item template #19019 · 力量'), findsOneWidget);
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
        tableLabel: FoxyMessage.literal('物品模板'),
        recordKey: '#19019',
        recordName: '雷霆之怒',
        keyValues: {'entry': 19019},
        summaryFields: {'Quality': '5', 'ItemLevel': '80'},
      );
      const secondContext = AgentRecordContext(
        table: 'smart_scripts',
        tableLabel: FoxyMessage.literal('SmartAI 脚本'),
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
      expect(iconWithoutTooltip('清除记录上下文'), findsOneWidget);
      expect(
        find.ancestor(
          of: find.text('当前记录'),
          matching: find.byType(ShadTooltip),
        ),
        findsNothing,
      );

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
      expect(find.text('SmartAI 脚本 #10184:0'), findsOneWidget);
    },
  );

  testWidgets('AskAgentActionButton opens Lorekeeper with record context', (
    tester,
  ) async {
    final routerFacade = RouterFacade();
    const recordContext = AgentRecordContext(
      table: 'creature_template',
      tableLabel: FoxyMessage.literal('生物模板'),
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

    final expectedTooltip = FoxyTexts.chinese.resolve(
      FoxyShortcut.askAgent.label,
    );
    final button = find.byType(AskAgentActionButton);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await tester.pump();
    await gesture.moveTo(tester.getCenter(button));
    await tester.pumpAndSettle();
    expect(find.text(expectedTooltip), findsOneWidget);

    await tester.tap(button);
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

  testWidgets(
    'AgentPage session rows support keyboard focus, visible focus border, and Enter/Space activation',
    (tester) async {
      final viewModel = _TestAgentViewModel(
        _UnconfiguredAgentConfig(),
        configured: true,
      );
      viewModel.sessions.value = [
        AgentChatSessionMeta(
          id: 's1',
          title: '会话一',
          updatedAt: DateTime(2026, 12, 24),
        ),
        AgentChatSessionMeta(
          id: 's2',
          title: '会话二',
          updatedAt: DateTime(2026, 12, 25),
        ),
      ];
      viewModel.activeSessionId.value = 's1';
      GetIt.instance.registerSingleton<AgentViewModel>(viewModel);

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          home: const Scaffold(body: AgentPage()),
        ),
      );
      await tester.pumpAndSettle();

      // Focus the second session tile and press Enter to switch once.
      final secondTile = find.byKey(const ValueKey(('tile', 's2')));
      Focus.of(
        tester.element(
          find.descendant(
            of: secondTile,
            matching: find.byType(GestureDetector),
          ),
        ),
      ).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pump();
      expect(
        find.descendant(
          of: secondTile,
          matching: find.byWidgetPredicate(
            (w) => w is Container && w.foregroundDecoration != null,
          ),
        ),
        findsOneWidget,
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(viewModel.activeSessionId.value, 's2');

      // Focus the new session row and press Space to start a fresh session.
      final newSessionTile = find.byKey(const ValueKey('new_session'));
      Focus.of(
        tester.element(
          find.descendant(
            of: newSessionTile,
            matching: find.byType(GestureDetector),
          ),
        ),
      ).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(viewModel.activeSessionId.value, isNull);
    },
  );

  testWidgets(
    'AgentStepDisclosure, AgentAssistantReply, AgentComposer, and AgentStepShimmer support keyboard toggle and reduced motion',
    (tester) async {
      final textController = TextEditingController();
      final focusNode = FocusNode();
      addTearDown(() {
        textController.dispose();
        focusNode.dispose();
      });

      Widget buildWidgets({required bool disableAnimations}) {
        return MediaQuery(
          data: MediaQueryData(disableAnimations: disableAnimations),
          child: ShadApp(
            theme: FoxyTheme.light(),
            home: Scaffold(
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AgentStepDisclosure(
                    key: const ValueKey('disclosure'),
                    storageId: 'step-1',
                    title: const Text('已思考 2 秒'),
                    children: const [Text('推理详情内容')],
                  ),
                  const AgentAssistantReply(text: '回答正文', canCopy: true),
                  AgentComposer(
                    controller: textController,
                    focusNode: focusNode,
                    running: false,
                    configured: true,
                    ready: true,
                    onSend: () {},
                    onStop: () {},
                    onConfigure: () {},
                  ),
                ],
              ),
            ),
          ),
        );
      }

      // Reduced motion sets all transition durations to Duration.zero.
      await tester.pumpWidget(buildWidgets(disableAnimations: true));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<TweenAnimationBuilder<double>>(
              find.descendant(
                of: find.byType(AgentStepDisclosure),
                matching: find.byType(TweenAnimationBuilder<double>),
              ),
            )
            .duration,
        Duration.zero,
      );
      expect(
        tester
            .widget<AnimatedRotation>(
              find.descendant(
                of: find.byType(AgentStepDisclosure),
                matching: find.byType(AnimatedRotation),
              ),
            )
            .duration,
        Duration.zero,
      );
      expect(
        tester
            .widget<AnimatedOpacity>(
              find.descendant(
                of: find.byType(AgentAssistantReply),
                matching: find.byType(AnimatedOpacity),
              ),
            )
            .duration,
        Duration.zero,
      );
      expect(
        tester
            .widget<AnimatedContainer>(
              find.descendant(
                of: find.byType(AgentComposer),
                matching: find.byType(AnimatedContainer),
              ),
            )
            .duration,
        Duration.zero,
      );

      // Focus disclosure header and toggle via Space -> Enter.
      final headerText = find.text('已思考 2 秒');
      expect(find.text('推理详情内容'), findsNothing);
      Focus.of(tester.element(headerText)).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pump();
      expect(
        find.ancestor(
          of: headerText,
          matching: find.byWidgetPredicate(
            (w) => w is Container && w.foregroundDecoration != null,
          ),
        ),
        findsOneWidget,
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(find.text('推理详情内容'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.text('推理详情内容'), findsNothing);

      // Normal motion restores FoxyTheme motion tokens.
      await tester.pumpWidget(buildWidgets(disableAnimations: false));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<TweenAnimationBuilder<double>>(
              find.descendant(
                of: find.byType(AgentStepDisclosure),
                matching: find.byType(TweenAnimationBuilder<double>),
              ),
            )
            .duration,
        FoxyTheme.motionNormal,
      );
      expect(
        tester
            .widget<AnimatedRotation>(
              find.descendant(
                of: find.byType(AgentStepDisclosure),
                matching: find.byType(AnimatedRotation),
              ),
            )
            .duration,
        FoxyTheme.motionNormal,
      );
      expect(
        tester
            .widget<AnimatedOpacity>(
              find.descendant(
                of: find.byType(AgentAssistantReply),
                matching: find.byType(AnimatedOpacity),
              ),
            )
            .duration,
        FoxyTheme.motionFast,
      );
      expect(
        tester
            .widget<AnimatedContainer>(
              find.descendant(
                of: find.byType(AgentComposer),
                matching: find.byType(AnimatedContainer),
              ),
            )
            .duration,
        FoxyTheme.motionFast,
      );

      // AgentStepShimmer handles absent MediaQuery and reduced motion cleanly.
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: AgentStepShimmer(
            colors: FoxyTheme.colorsFor(FoxyThemePreset.foxy, Brightness.light),
            child: const Text('思考中'),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    },
  );
}

class _DeferredSessionListStore extends AgentSessionStore {
  final Future<List<AgentChatSessionMeta>> _sessions;

  _DeferredSessionListStore(this._sessions);

  @override
  Future<List<AgentChatSessionMeta>> list() => _sessions;
}

class _PendingAgentConfig extends ConfigUtil {
  final Future<Map<String, dynamic>> _config;

  _PendingAgentConfig(this._config);

  @override
  Future<Map<String, dynamic>> load() => _config;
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
  late final _running = computed(
    () => runningIds.value.contains(activeSessionId.value),
  );
  final deletedIds = <String>[];

  _TestAgentViewModel(ConfigUtil configUtil, {bool configured = false})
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
    if (configured) {
      provider.value = const AgentProviderConfig(
        baseUrl: 'https://example.test/v1',
        apiKey: '',
        model: 'test-model',
      );
    }
    ready.value = true;
  }

  @override
  Computed<bool> get running => _running;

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
