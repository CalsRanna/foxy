import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/agent/model/agent_chat_session.dart';
import 'package:foxy/feature/agent/model/agent_error_message.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/agent/storage/agent_session_store.dart';
import 'package:foxy/feature/agent/use_case/agent_chat_use_case.dart';
import 'package:foxy/feature/agent/use_case/agent_provider_config_use_case.dart';
import 'package:foxy/feature/agent/use_case/agent_read_only_data_source.dart';
import 'package:foxy/feature/agent/use_case/load_record_context_summary_use_case.dart';
import 'package:foxy/feature/agent/view_model/agent_provider_state_view_model.dart';
import 'package:foxy/feature/agent/view_model/agent_view_model.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

void main() {
  late Directory tempDir;
  late AgentSessionStore store;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('foxy_agent_vm_test');
    store = AgentSessionStore(root: Directory('${tempDir.path}/session'));
  });

  tearDown(() async {
    await store.list();
    await tempDir.delete(recursive: true);
  });

  test('Sending during deletion cannot recreate the transcript', () async {
    await store.createSession('one');
    await store.appendMessage('one', AgentChatRole.user, 'first');
    final chat = _FakeChat();
    final vm = _buildViewModel(chat, store);
    addTearDown(vm.dispose);
    await vm.initSignals();
    vm.draftController.init('second');
    final deletion = vm.deleteSession('one');
    await vm.send(texts: FoxyTexts.chinese);
    await deletion;
    expect(chat.receivedMessages, isEmpty);
    expect(await store.list(), isEmpty);
    expect(await store.load('one'), isNull);
  });

  test(
    'A missing fallback session leaves a blank composer after deletion',
    () async {
      for (final id in ['one', 'two']) {
        await store.createSession(id);
        await store.appendMessage(id, AgentChatRole.user, 'visible $id');
      }
      final vm = _buildViewModel(_FakeChat(), store);
      addTearDown(vm.dispose);
      await vm.initSignals();
      final id = vm.activeSessionId.value!;
      final next = vm.sessions.value.firstWhere((m) => m.id != id).id;
      await store.deleteSession(next);
      vm.draftController.init('draft');
      await vm.deleteSession(id);
      expect(vm.activeSessionId.value, isNull);
      expect(vm.activeSession, isNull);
      expect(vm.messages.value, isEmpty);
      expect(vm.draftController.collect(), isEmpty);
    },
  );

  for (final failLoad in [false, true]) {
    test(
      'Deletion clears the old session before fallback loading (failure $failLoad)',
      () async {
        final delayed = _DelayedLoadStore(root: tempDir);
        for (final id in ['one', 'two', 'three']) {
          await delayed.createSession(id);
          await delayed.appendMessage(id, AgentChatRole.user, 'visible $id');
        }
        final vm = _buildViewModel(_FakeChat(), delayed);
        addTearDown(vm.dispose);
        await vm.initSignals();
        final sessions = vm.sessions.value;
        delayed.delayedId = sessions[1].id;
        vm.draftController.init('draft');
        final deletion = vm.deleteSession(sessions.first.id);
        await delayed.started.future;
        expect(vm.activeSessionId.value, isNull);
        expect(vm.messages.value, isEmpty);
        expect(vm.draftController.collect(), isEmpty);
        if (failLoad) {
          delayed.resume.completeError(
            const FileSystemException('unreadable transcript'),
          );
          await deletion;
          expect(vm.activeSessionId.value, isNull);
          expect(vm.messages.value, isEmpty);
        } else {
          final chosen = sessions.last.id;
          await vm.selectSession(chosen);
          delayed.resume.complete();
          await deletion;
          expect(vm.activeSessionId.value, chosen);
          expect(vm.messages.value.single.text, 'visible $chosen');
        }
      },
    );
  }

  test(
    'A failed delete keeps the active session, messages and draft',
    () async {
      final failing = _FailingDeleteStore(root: tempDir);
      await failing.createSession('prior');
      await failing.appendMessage('prior', AgentChatRole.user, 'question');
      final vm = _buildViewModel(_FakeChat(), failing);
      addTearDown(vm.dispose);
      await vm.initSignals();
      final original = vm.activeSession!;
      vm.draftController.init('draft');
      await expectLater(
        vm.deleteSession('prior'),
        throwsA(isA<FileSystemException>()),
      );
      expect(vm.sessions.value.single.id, 'prior');
      expect(vm.activeSession, same(original));
      expect(vm.messages.value.single.text, 'question');
      expect(vm.draftController.collect(), 'draft');
      expect((await failing.list()).single.id, 'prior');
    },
  );

  test(
    'A deletion error after removing the transcript clears the missing session',
    () async {
      final failing = _FailingDeleteStore(root: tempDir, removeFirst: true);
      await failing.createSession('prior');
      await failing.appendMessage('prior', AgentChatRole.user, 'question');
      final vm = _buildViewModel(_FakeChat(), failing);
      addTearDown(vm.dispose);
      await vm.initSignals();
      vm.draftController.init('draft');
      await expectLater(
        vm.deleteSession('prior'),
        throwsA(isA<FileSystemException>()),
      );
      expect(await failing.list(), isEmpty);
      expect(vm.sessions.value, isEmpty);
      expect(vm.activeSessionId.value, isNull);
      expect(vm.messages.value, isEmpty);
      expect(vm.draftController.collect(), isEmpty);
    },
  );

  test('the next send sees DBC tables added to the database', () async {
    final config = _MemoryConfigUtil();
    final driver = _CatalogDriver();
    final firstChat = _FakeChat();
    final secondChat = _FakeChat();
    final catalogs = <TableCatalog>[];
    final viewModel = AgentViewModel(
      providerState: AgentProviderStateViewModel(
        useCase: AgentProviderConfigUseCase(config),
      ),
      dataSource: AgentReadOnlyDataSource(config, laconic: Laconic(driver)),
      sessionStore: store,
      titleGenerator: (_, _) async => null,
      chatFactory:
          ({required provider, required catalog, required dataSource}) {
            catalogs.add(catalog);
            return catalogs.length == 1 ? firstChat : secondChat;
          },
    );
    addTearDown(viewModel.dispose);
    await viewModel.initSignals();

    viewModel.draftController.init('有哪些 DBC 表？');
    await viewModel.send(texts: FoxyTexts.chinese);
    await firstChat.controller.close();
    expect(catalogs.single.find('foxy.dbc_spell'), isNull);

    driver.tables.add('dbc_spell');
    viewModel.draftController.init('现在有哪些 DBC 表？');
    await viewModel.send(texts: FoxyTexts.chinese);
    await secondChat.controller.close();

    expect(catalogs.last.find('foxy.dbc_spell'), isNotNull);
    expect(driver.readCount, 2);
  });

  test(
    'tool calls retain their identity when their label is translated',
    () async {
      final chat = _FakeChat();
      final vm = _buildViewModel(chat, store);
      addTearDown(vm.dispose);
      await vm.initSignals();
      vm.draftController.init('query');
      await vm.send(texts: FoxyTexts.english);
      chat.controller.add(
        const AgentToolCallEvent(
          callId: 'call_en',
          name: 'query_rows',
          arguments: {'name': '力量'},
        ),
      );
      await pumpEventQueue();
      final call = vm.messages.value.last;
      expect(call.text, 'Call query_rows {"name":"力量"}');
      expect(
        call.displayText(FoxyTexts.chinese),
        '调用 query_rows {"name":"力量"}',
      );
      final saved = (await store.load(vm.activeSessionId.value!))!
          .messages
          .last;
      expect(saved.toolCallId, 'call_en');
      expect(saved.displayText(FoxyTexts.chinese), call.text);
      await chat.controller.close();
    },
  );

  test('interleaves assistant text and tool calls in model order', () async {
    final chat = _FakeChat();
    final viewModel = _buildViewModel(chat, store);
    addTearDown(viewModel.dispose);
    await viewModel.initSignals();

    viewModel.draftController.init('query');
    await viewModel.send(texts: FoxyTexts.chinese);

    chat.controller.add(const AgentTextDeltaEvent('我先查一下。'));
    chat.controller.add(
      const AgentToolCallEvent(
        callId: 'call_1',
        name: 'query_rows',
        arguments: {'table': 'creature_template'},
      ),
    );
    await pumpEventQueue();
    final tool = viewModel.messages.value.last;
    expect(tool.role, AgentChatRole.tool);
    expect(tool.text, '调用 query_rows {"table":"creature_template"}');
    expect(viewModel.isToolInProgress(tool), isTrue);

    chat.controller.add(
      const AgentToolResultEvent(
        callId: 'call_1',
        name: 'query_rows',
        output: '{"count":2}',
        isError: false,
      ),
    );
    await pumpEventQueue();
    expect(viewModel.isToolInProgress(tool), isFalse);
    expect(tool.toolResult?.output, '{"count":2}');

    chat.controller.add(const AgentTextDeltaEvent('找到 2 条。'));
    chat.controller.add(const AgentCompletedEvent());
    await chat.controller.close();
    await pumpEventQueue();

    final messages = viewModel.messages.value;
    expect(messages.map((message) => message.role), [
      AgentChatRole.user,
      AgentChatRole.assistant,
      AgentChatRole.tool,
      AgentChatRole.assistant,
    ]);
    expect(messages[1].text, '我先查一下。');
    expect(messages[3].text, '找到 2 条。');
    expect(viewModel.running.value, isFalse);
    final restored = await store.load(viewModel.activeSessionId.value!);
    expect(restored!.messages[2].toolResult?.output, tool.toolResult?.output);
  });

  test(
    'repeated calls keep their own out-of-order results after reload',
    () async {
      final chat = _FakeChat();
      final viewModel = _buildViewModel(chat, store);
      addTearDown(viewModel.dispose);
      await viewModel.initSignals();
      viewModel.draftController.init('query');
      await viewModel.send(texts: FoxyTexts.chinese);
      final session = viewModel.activeSession!;
      for (final id in ['a', 'b']) {
        chat.controller.add(
          AgentToolCallEvent(callId: id, name: 'list_tables', arguments: {}),
        );
      }
      const results = [
        AgentToolResultEvent(
          callId: 'b',
          name: 'list_tables',
          output: '超时',
          isError: true,
        ),
        AgentToolResultEvent(
          callId: 'a',
          name: 'list_tables',
          output: '["creature"]',
          isError: false,
        ),
      ];
      results.forEach(chat.controller.add);
      await pumpEventQueue();
      final calls = session.messages.where(
        (row) => row.role == AgentChatRole.tool,
      );
      expect(calls.map((row) => row.toolResult?.output), [
        '["creature"]',
        '超时',
      ]);
      final items = [
        for (final id in ['a', 'b'])
          {
            'type': 'function_call',
            'call_id': id,
            'name': 'list_tables',
            'arguments': '{}',
          },
        for (final result in results)
          {
            'type': 'function_call_output',
            'call_id': result.callId,
            'output': result.output,
          },
      ];
      session.session.addItems(items);
      chat.controller.add(const AgentCompletedEvent());
      await chat.controller.close();

      final restored = (await store.load(session.id))!;
      expect(restored.session.items.skip(1), items);
      final rows = restored.messages.where(
        (row) => row.role == AgentChatRole.tool,
      );
      expect(rows.map((row) => row.toolResult?.output), ['["creature"]', '超时']);
      expect(rows.map((row) => row.toolFailed), [false, true]);
    },
  );

  group('Provider failures', () {
    Future<void> checkFailure(MockClient client, String message) async {
      final viewModel = _buildViewModel(
        AgentChatUseCase(
          provider: _testProvider,
          catalog: const TableCatalog([]),
          dataSource: _FakeDataSource(),
          httpClient: client,
        ),
        store,
      );
      addTearDown(viewModel.dispose);
      await viewModel.initSignals();
      viewModel.draftController.init('查询');
      await viewModel.send(texts: FoxyTexts.chinese);
      await pumpEventQueue();

      expect(viewModel.running.value, isFalse);
      final text = '本轮未完成：$message';
      final expected = [
        (AgentChatRole.user, '查询'),
        (AgentChatRole.error, text),
      ];
      expect(viewModel.messages.value.map((m) => (m.role, m.text)), expected);
      final saved = (await store.load(viewModel.activeSessionId.value!))!;
      expect(saved.messages.map((m) => (m.role, m.text)), expected);
      expect(saved.session.items, [
        {'role': 'user', 'content': '查询'},
        {'role': 'assistant', 'content': 'Foxy 运行诊断：$text'},
      ]);
    }

    for (final code in [401, 403, 404, 429, 503, 400]) {
      test(
        'maps HTTP $code before displaying and saving the failure',
        () async {
          await checkFailure(
            MockClient((_) async => http.Response('private response', code)),
            FoxyTexts.chinese.resolve(
              AgentErrorMessage.describe(
                AgentHttpException(statusCode: code, body: ''),
              ),
            ),
          );
        },
      );
    }

    test('keeps stream diagnostics out of the conversation', () async {
      await checkFailure(
        MockClient(
          (_) async => http.Response(
            'data: {"type":"error","message":"private stream error"}\n\n',
            200,
          ),
        ),
        'AI 助手调用失败，请检查网络和模型配置后重试',
      );
    });

    test('keeps network diagnostics out of the conversation', () async {
      await checkFailure(
        MockClient(
          (_) async => throw http.ClientException('private network error'),
        ),
        'AI 助手调用失败，请检查网络和模型配置后重试',
      );
    });
  });

  test('records failures once and replays the run failure after reopening', () async {
    final chat = _FakeChat();
    final viewModel = _buildViewModel(chat, store);
    addTearDown(viewModel.dispose);
    await viewModel.initSignals();
    viewModel.draftController.init('query');
    await viewModel.send(texts: FoxyTexts.chinese);

    chat.controller.add(
      const AgentToolCallEvent(
        callId: 'call_1',
        name: 'query_rows',
        arguments: {},
      ),
    );
    const toolFailure = AgentToolResultEvent(
      callId: 'call_1',
      name: 'query_rows',
      output: '查询超时',
      isError: true,
    );
    chat.controller.add(toolFailure);
    chat.controller.add(toolFailure);
    await pumpEventQueue();

    expect(viewModel.running.value, isTrue);
    expect(viewModel.messages.value.map((message) => message.role), [
      AgentChatRole.user,
      AgentChatRole.tool,
    ]);
    expect(viewModel.messages.value.last.text, '调用 query_rows');
    expect(viewModel.messages.value.last.toolFailed, isTrue);
    expect(viewModel.messages.value.last.toolResult?.output, '查询超时');

    chat.controller.add(const AgentTextDeltaEvent('已完成部分查询。'));
    chat.controller.add(AgentFailedEvent(AgentHttpException.statusOnly(401)));
    await pumpEventQueue();

    expect(viewModel.running.value, isFalse);
    expect(viewModel.messages.value.skip(2).map((message) => message.role), [
      AgentChatRole.assistant,
      AgentChatRole.error,
    ]);

    final requestInput = Completer<Object?>();
    final resumed = _buildViewModel(
      AgentChatUseCase(
        provider: viewModel.provider.value!,
        catalog: const TableCatalog([]),
        dataSource: _FakeDataSource(),
        httpClient: MockClient((request) async {
          requestInput.complete(
            jsonDecode(utf8.decode(request.bodyBytes))['input'],
          );
          return http.Response(
            'data: {"type":"response.completed","response":{"output":[]}}\n\n',
            200,
          );
        }),
      ),
      store,
    );
    addTearDown(resumed.dispose);
    await resumed.initSignals();
    expect(resumed.activeSessionId.value, viewModel.activeSessionId.value);
    expect(
      resumed.messages.value.map((message) => (message.role, message.text)),
      viewModel.messages.value.map((message) => (message.role, message.text)),
    );
    const failure = '本轮未完成：AI 模型鉴权失败，请检查 API Key 和权限配置';
    expect(resumed.messages.value.last.text, failure);
    expect(resumed.messages.value[1].toolFailed, isTrue);
    expect(resumed.messages.value[1].toolResult?.output, '查询超时');

    resumed.draftController.init('接着查');
    await resumed.send(texts: FoxyTexts.chinese);
    expect(await requestInput.future, [
      {'role': 'user', 'content': 'query'},
      {'role': 'assistant', 'content': 'Foxy 运行诊断：$failure'},
      {'role': 'user', 'content': '接着查'},
    ]);
    await pumpEventQueue();
  });

  test(
    'keeps the user input when setup fails before calling the provider',
    () async {
      final catalog = Completer<TableCatalog>();
      final viewModel = _buildViewModel(
        _FakeChat(),
        store,
        dataSource: _FakeDataSource(firstCatalog: catalog.future),
      );
      addTearDown(viewModel.dispose);
      await viewModel.initSignals();
      viewModel.draftController.init('查询');
      final send = viewModel.send(texts: FoxyTexts.chinese);
      catalog.completeError(StateError('catalog failed'));
      await send;

      final restored = (await store.load(viewModel.activeSessionId.value!))!;
      expect(restored.session.items, [
        {'role': 'user', 'content': '查询'},
        {'role': 'assistant', 'content': 'Foxy 运行诊断：本轮未完成：内部状态异常，请重试'},
      ]);
    },
  );

  test(
    'records and persists reasoning duration across session reloads',
    () async {
      var currentTime = DateTime.utc(2026, 12, 6, 15, 0, 0);
      final chat = _FakeChat();
      final viewModel = _buildViewModel(chat, store, now: () => currentTime);
      addTearDown(viewModel.dispose);
      await viewModel.initSignals();

      viewModel.draftController.init('查一下法术');
      await viewModel.send(texts: FoxyTexts.chinese);
      chat.controller.add(const AgentReasoningStartedEvent());
      chat.controller.add(const AgentReasoningDeltaEvent('先查表'));
      await pumpEventQueue();
      currentTime = currentTime.add(const Duration(milliseconds: 4200));
      chat.controller.add(const AgentReasoningDoneEvent());
      chat.controller.add(const AgentTextDeltaEvent('完成'));
      chat.controller.add(const AgentCompletedEvent());
      await chat.controller.close();
      await pumpEventQueue();

      final reasoning = viewModel.messages.value.singleWhere(
        (message) => message.role == AgentChatRole.reasoning,
      );
      expect(reasoning.durationMs, 4200);

      final restored = (await store.load(viewModel.activeSessionId.value!))!;
      final restoredReasoning = restored.messages.singleWhere(
        (message) => message.role == AgentChatRole.reasoning,
      );
      expect(restoredReasoning.durationMs, 4200);
    },
  );

  test(
    'keeps streamed and completed reasoning separate from the answer',
    () async {
      final chat = _FakeChat();
      final viewModel = _buildViewModel(chat, store);
      addTearDown(viewModel.dispose);
      await viewModel.initSignals();
      viewModel.draftController.init('query');
      await viewModel.send(texts: FoxyTexts.chinese);
      final sessionId = viewModel.activeSessionId.value!;

      chat.controller.add(const AgentReasoningStartedEvent());
      chat.controller.add(const AgentReasoningDeltaEvent('先检查'));
      chat.controller.add(const AgentReasoningDeltaEvent('表结构。'));
      await pumpEventQueue();

      final active = viewModel.messages.value.last;
      expect(active.role, AgentChatRole.reasoning);
      expect(active.text, '先检查表结构。');
      expect(viewModel.isReasoningInProgress(active), isTrue);

      chat.controller.add(const AgentReasoningDoneEvent());
      chat.controller.add(
        const AgentToolCallEvent(
          callId: 'call_1',
          name: 'list_tables',
          arguments: {},
        ),
      );
      chat.controller.add(const AgentTextDeltaEvent('查询完成。'));
      chat.controller.add(const AgentReasoningDoneEvent('已核对查询结果。'));
      chat.controller.add(const AgentCompletedEvent());
      await chat.controller.close();
      await pumpEventQueue();

      expect(viewModel.isReasoningInProgress(active), isFalse);
      final messages = viewModel.messages.value;
      expect(messages.map((message) => message.role), [
        AgentChatRole.user,
        AgentChatRole.reasoning,
        AgentChatRole.tool,
        AgentChatRole.reasoning,
        AgentChatRole.assistant,
      ]);
      expect(messages.map((message) => message.text), [
        'query',
        '先检查表结构。',
        '调用 list_tables',
        '已核对查询结果。',
        '查询完成。',
      ]);

      await store.createSession('after_reasoning');
      final restored = await store.load(sessionId);
      expect(
        restored?.messages.map((message) => message.toJson()),
        messages.map((message) => message.toJson()),
      );
    },
  );

  test('shows a placeholder reply when the run has only tool calls', () async {
    final chat = _FakeChat();
    final viewModel = _buildViewModel(chat, store);
    addTearDown(viewModel.dispose);
    await viewModel.initSignals();

    viewModel.draftController.init('query');
    await viewModel.send(texts: FoxyTexts.chinese);

    chat.controller.add(
      const AgentToolCallEvent(
        callId: 'call_1',
        name: 'list_tables',
        arguments: {},
      ),
    );
    chat.controller.add(
      const AgentToolResultEvent(
        callId: 'call_1',
        name: 'list_tables',
        output: '{}',
        isError: false,
      ),
    );
    chat.controller.add(const AgentCompletedEvent());
    await chat.controller.close();
    await pumpEventQueue();

    final messages = viewModel.messages.value;
    expect(messages.map((message) => message.role), [
      AgentChatRole.user,
      AgentChatRole.tool,
      AgentChatRole.assistant,
    ]);
    expect(messages.last.text, '（无回复）');
    expect(viewModel.running.value, isFalse);
  });

  test('restores persisted sessions on init', () async {
    await store.createSession('s1');
    await store.appendMessage('s1', AgentChatRole.user, '恢复的会话');
    await store.appendItem('s1', {'role': 'user', 'content': '恢复的会话'});

    final chat = _FakeChat();
    final viewModel = _buildViewModel(chat, store);
    addTearDown(viewModel.dispose);

    await viewModel.initSignals();

    expect(viewModel.sessions.value.single.id, 's1');
    expect(viewModel.activeTitle, '恢复的会话');
    expect(viewModel.messages.value.single.text, '恢复的会话');
    expect(viewModel.activeSession?.session.items, hasLength(1));
  });

  test('finishes a background session while another is running', () async {
    final firstChat = _FakeChat();
    final secondChat = _FakeChat();
    final viewModel = _buildViewModel(firstChat, store, nextChat: secondChat);
    addTearDown(viewModel.dispose);
    await viewModel.initSignals();

    viewModel.draftController.init('第一问');
    await viewModel.send(texts: FoxyTexts.chinese);
    final firstSession = viewModel.activeSession!;
    firstChat.controller.add(const AgentReasoningDeltaEvent('第一段推理'));
    await pumpEventQueue();
    final reasoning = viewModel.messages.value.last;

    viewModel.startNewSession();
    expect(viewModel.running.value, isFalse);
    viewModel.draftController.init('第二问');
    await viewModel.send(texts: FoxyTexts.chinese);
    final secondSession = viewModel.activeSession!;
    expect(secondSession.id, isNot(firstSession.id));

    await viewModel.selectSession(firstSession.id);
    expect(viewModel.running.value, isTrue);
    expect(viewModel.isReasoningInProgress(reasoning), isTrue);
    await viewModel.deleteSession(firstSession.id);
    expect(viewModel.sessions.value, hasLength(2));
    await viewModel.selectSession(secondSession.id);

    firstChat.controller.add(const AgentTextDeltaEvent('第一答'));
    firstSession.session.addItems([
      {'role': 'assistant', 'content': '第一答'},
    ]);
    firstChat.controller.add(const AgentCompletedEvent());
    await firstChat.controller.close();
    expect(viewModel.running.value, isTrue);
    expect(viewModel.messages.value.first.text, '第二问');
    expect(firstChat.closeCount, 1);
    expect(secondChat.closeCount, 0);

    secondChat.controller.add(const AgentTextDeltaEvent('第二答'));
    secondSession.session.addItems([
      {'role': 'assistant', 'content': '第二答'},
    ]);
    await secondChat.controller.close();
    expect(viewModel.running.value, isFalse);
    expect(viewModel.messages.value.map((message) => message.text), [
      '第二问',
      '第二答',
    ]);
    expect(secondChat.closeCount, 1);

    final firstSaved = (await store.load(firstSession.id))!;
    final secondSaved = (await store.load(secondSession.id))!;
    expect(firstSaved.messages.map((message) => message.text), [
      '第一问',
      '第一段推理',
      '第一答',
    ]);
    expect(firstSaved.session.items.map((item) => item['content']), [
      '第一问',
      '第一答',
    ]);
    expect(secondSaved.session.items.map((item) => item['content']), [
      '第二问',
      '第二答',
    ]);
  });

  test('stopping a session during startup leaves another run active', () async {
    final firstCatalog = Completer<TableCatalog>();
    final chat = _FakeChat();
    final viewModel = _buildViewModel(
      chat,
      store,
      dataSource: _FakeDataSource(firstCatalog: firstCatalog.future),
    );
    addTearDown(viewModel.dispose);
    await viewModel.initSignals();

    viewModel.draftController.init('要停止的问题');
    final firstSend = viewModel.send(texts: FoxyTexts.chinese);
    final firstId = viewModel.activeSessionId.value!;
    viewModel.startNewSession();
    viewModel.draftController.init('继续的问题');
    await viewModel.send(texts: FoxyTexts.chinese);
    final secondId = viewModel.activeSessionId.value!;
    expect(secondId, isNot(firstId));

    await viewModel.selectSession(firstId);
    viewModel.stop();
    expect(viewModel.running.value, isFalse);
    await viewModel.selectSession(secondId);
    firstCatalog.complete(const TableCatalog([]));
    await firstSend;

    expect(viewModel.running.value, isTrue);
    expect(chat.closeCount, 0);
    chat.controller.add(const AgentTextDeltaEvent('继续的回答'));
    await pumpEventQueue();
    viewModel.stop();
    expect(viewModel.messages.value.last.text, '继续的回答');
    expect(viewModel.running.value, isFalse);
    expect(chat.closeCount, 1);
    await chat.controller.close();
  });

  for (final interrupt in ['stop', 'dispose']) {
    test('reopens and sends after $interrupt during a tool call', () async {
      final tool = _PendingTool();
      const call = {
        'type': 'function_call',
        'call_id': 'call_1',
        'name': 'pending_tool',
        'arguments': '{}',
      };
      final viewModel = _buildViewModel(
        AgentChatUseCase(
          provider: _testProvider,
          catalog: const TableCatalog([]),
          dataSource: _FakeDataSource(),
          featureTool: tool,
          httpClient: MockClient((_) async {
            final event = jsonEncode({
              'type': 'response.completed',
              'response': {
                'output': [call],
              },
            });
            return http.Response('data: $event\n\n', 200);
          }),
        ),
        store,
      );
      if (interrupt == 'stop') addTearDown(viewModel.dispose);
      await viewModel.initSignals();
      viewModel.draftController.init('query');
      await viewModel.send(texts: FoxyTexts.chinese);
      await tool.started.future;
      final original = viewModel.activeSession!;

      if (interrupt == 'stop') {
        viewModel.stop();
      } else {
        viewModel.dispose();
      }
      tool.result.complete('late result');
      await pumpEventQueue();

      final requestInput = Completer<Object?>();
      final reopened = _buildViewModel(
        AgentChatUseCase(
          provider: _testProvider,
          catalog: const TableCatalog([]),
          dataSource: _FakeDataSource(),
          httpClient: MockClient((request) async {
            requestInput.complete(
              jsonDecode(utf8.decode(request.bodyBytes))['input'],
            );
            return http.Response(
              'data: {"type":"response.completed","response":{"output":[]}}\n\n',
              200,
            );
          }),
        ),
        store,
      );
      addTearDown(reopened.dispose);
      await reopened.initSignals();
      expect(reopened.activeSessionId.value, original.id);
      expect(
        reopened.messages.value.map((message) => message.role),
        contains(AgentChatRole.tool),
      );

      reopened.draftController.init('retry');
      await reopened.send(texts: FoxyTexts.chinese);
      const user = {'role': 'user', 'content': 'query'};
      expect(await requestInput.future, [
        user,
        {'role': 'user', 'content': 'retry'},
      ]);
      expect(original.session.items, [user]);
      await pumpEventQueue();
    });
  }

  test(
    'saves a draft only on send and names the originating session',
    () async {
      final chat = _FakeChat();
      final title = Completer<String?>();
      final namingInputs = <(String, String)>[];
      final viewModel = _buildViewModel(
        chat,
        store,
        titleGenerator: (provider, text) {
          namingInputs.add((provider.model, text));
          return title.future;
        },
      );
      addTearDown(viewModel.dispose);
      await viewModel.initSignals();
      viewModel.startNewSession();
      expect(viewModel.activeSessionId.value, isNull);
      expect(await store.list(), isEmpty);

      viewModel.draftController.init('帮我查询掉落亚麻布的生物');
      await viewModel.send(texts: FoxyTexts.chinese);
      final id = viewModel.activeSessionId.value!;
      expect(
        id,
        matches(
          RegExp(
            r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
          ),
        ),
      );
      expect(viewModel.activeTitle, '帮我查询掉落亚麻布的生物');
      expect(namingInputs, [('test-model', '帮我查询掉落亚麻布的生物')]);
      expect(viewModel.running.value, isTrue);

      viewModel.startNewSession();
      viewModel.draftController.init('另一个草稿');
      title.complete('亚麻布掉落查询');
      chat.controller.add(const AgentTextDeltaEvent('查询完成。'));
      await chat.controller.close();
      await pumpEventQueue();

      expect(viewModel.activeSessionId.value, isNull);
      expect(viewModel.sessions.value.single.title, '亚麻布掉落查询');
      expect((await store.load(id))!.title, '亚麻布掉落查询');
      expect(viewModel.draftController.collect(), '另一个草稿');
      await viewModel.selectSession(id);
      expect(viewModel.activeTitle, '亚麻布掉落查询');
      expect(viewModel.draftController.collect(), isEmpty);
      viewModel.startNewSession();
      expect(viewModel.draftController.collect(), '另一个草稿');
    },
  );

  test('updates the active model when settings save a new provider', () async {
    final providerState = AgentProviderStateViewModel(
      useCase: AgentProviderConfigUseCase(_MemoryConfigUtil()),
    );
    final viewModel = _buildViewModel(
      _FakeChat(),
      store,
      providerState: providerState,
    );
    addTearDown(viewModel.dispose);
    await viewModel.initSignals();
    expect(viewModel.provider.value?.model, 'test-model');

    const updated = AgentProviderConfig(
      baseUrl: 'https://example.test/v1',
      apiKey: 'test-key',
      model: 'updated-model',
    );
    await providerState.save(updated);

    expect(viewModel.provider.value, same(updated));
    expect(viewModel.sessions.value, isEmpty);
  });

  test('startSessionWithContext keeps blank draft over history, loads summary, injects context once, and persists contextLabel', () async {
    await store.createSession('old-session');
    await store.appendMessage('old-session', AgentChatRole.user, '旧提问');
    await store.appendItem('old-session', {'role': 'user', 'content': '旧提问'});

    final firstChat = _FakeChat();
    final secondChat = _FakeChat();
    final summaryCompleter = Completer<List<Map<String, Object?>>>();
    final summaryLoader = LoadRecordContextSummaryUseCase.custom(
      getCatalog: () async => const TableCatalog([
        TableInfo(
          name: 'item_template',
          database: '',
          label: '物品模板',
          isBaseTable: true,
          columns: [
            ColumnInfo(name: 'entry', label: '', type: 'int', primaryKey: true),
            ColumnInfo(name: 'Quality', label: '', type: 'int'),
            ColumnInfo(name: 'ItemLevel', label: '', type: 'int'),
          ],
        ),
      ]),
      query: (_, [_ = const []]) => summaryCompleter.future,
    );

    final viewModel = _buildViewModel(
      firstChat,
      store,
      nextChat: secondChat,
      recordSummaryLoader: summaryLoader,
    );
    addTearDown(viewModel.dispose);

    const recordContext = AgentRecordContext(
      table: 'item_template',
      tableLabel: FoxyMessage.literal('物品模板'),
      recordKey: '#19019',
      recordName: '雷霆之怒，逐风者的祝福之剑',
      keyValues: {'entry': 19019},
    );
    viewModel.startSessionWithContext(recordContext);
    await viewModel.initSignals();

    // Must stay on the new blank draft instead of auto-selecting old-session.
    expect(viewModel.activeSessionId.value, isNull);
    expect(viewModel.attachedContext.value?.table, 'item_template');
    expect(viewModel.attachedContext.value?.loadingSummary, isTrue);

    summaryCompleter.complete([
      {'entry': 19019, 'Quality': 5, 'ItemLevel': 80},
    ]);
    await pumpEventQueue();
    expect(viewModel.attachedContext.value?.loadingSummary, isFalse);
    expect(viewModel.attachedContext.value?.summaryFields, {
      'Quality': '5',
      'ItemLevel': '80',
    });

    viewModel.draftController.init('这把武器哪里掉落？');
    await viewModel.send(texts: FoxyTexts.chinese);
    firstChat.controller.add(const AgentTextDeltaEvent('由任务获取。'));
    firstChat.controller.add(const AgentCompletedEvent());
    await firstChat.controller.close();
    await pumpEventQueue();

    // Attached chip is consumed after send; UI keeps the clean user question + contextLabel.
    expect(viewModel.attachedContext.value, isNull);
    final userMessage = viewModel.messages.value.first;
    expect(userMessage.text, '这把武器哪里掉落？');
    expect(userMessage.contextLabel, '物品模板 #19019 · 雷霆之怒，逐风者的祝福之剑');
    // Protocol input sent to the model carries the full structured record context.
    expect(firstChat.receivedMessages.single, contains('item_template'));
    expect(firstChat.receivedMessages.single, contains('entry=19019'));
    expect(firstChat.receivedMessages.single, contains('Quality=5'));
    expect(firstChat.receivedMessages.single, contains('这把武器哪里掉落？'));

    // Persisted transcript preserves contextLabel on reload.
    final sessionId = viewModel.activeSessionId.value!;
    final restored = (await store.load(sessionId))!;
    expect(restored.messages.first.contextLabel, '物品模板 #19019 · 雷霆之怒，逐风者的祝福之剑');

    // Follow-up turn in the same session does not re-inject the context block.
    viewModel.draftController.init('触发特效是什么？');
    await viewModel.send(texts: FoxyTexts.chinese);
    await secondChat.controller.close();
    await pumpEventQueue();
    expect(secondChat.receivedMessages.single, '触发特效是什么？');

    // Clearing attached context works cleanly.
    viewModel.startSessionWithContext(recordContext);
    expect(viewModel.attachedContext.value, isNotNull);
    viewModel.clearRecordContext();
    expect(viewModel.attachedContext.value, isNull);
  });
}

const _testProvider = AgentProviderConfig(
  baseUrl: 'https://example.test/v1',
  apiKey: 'test-key',
  model: 'test-model',
);

AgentViewModel _buildViewModel(
  AgentChatUseCase chat,
  AgentSessionStore store, {
  _FakeChat? nextChat,
  AgentProviderStateViewModel? providerState,
  AgentTitleGenerator? titleGenerator,
  _FakeDataSource? dataSource,
  LoadRecordContextSummaryUseCase? recordSummaryLoader,
  DateTime Function()? now,
}) {
  final chats = [chat, ?nextChat].iterator;
  return AgentViewModel(
    providerState:
        providerState ??
        AgentProviderStateViewModel(
          useCase: AgentProviderConfigUseCase(_MemoryConfigUtil()),
        ),
    dataSource: dataSource ?? _FakeDataSource(),
    recordSummaryLoader: recordSummaryLoader,
    chatFactory:
        ({
          required AgentProviderConfig provider,
          required TableCatalog catalog,
          required ReadOnlyDataSource dataSource,
        }) {
          expect(chats.moveNext(), isTrue);
          return chats.current;
        },
    titleGenerator: titleGenerator ?? (_, _) async => null,
    sessionStore: store,
    now: now,
  );
}

final class _CatalogDriver extends Fake implements DatabaseDriver {
  final tables = <String>[];
  var readCount = 0;

  @override
  final SqlGrammar grammar = MysqlGrammar();

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    expect(sql, contains('information_schema.columns'));
    readCount++;
    return [
      for (final table in tables)
        LaconicResult.fromMap({
          'TABLE_SCHEMA': 'foxy',
          'TABLE_NAME': table,
          'TABLE_TYPE': 'BASE TABLE',
          'COLUMN_NAME': 'ID',
          'DATA_TYPE': 'int',
        }),
    ];
  }
}

final class _DelayedLoadStore extends AgentSessionStore {
  String? delayedId;
  final started = Completer<void>();
  final resume = Completer<void>();

  _DelayedLoadStore({required super.root});

  @override
  Future<AgentChatSession?> load(String id) async {
    if (id == delayedId) {
      started.complete();
      await resume.future;
    }
    return super.load(id);
  }
}

final class _FailingDeleteStore extends AgentSessionStore {
  final bool removeFirst;

  _FailingDeleteStore({required super.root, this.removeFirst = false});

  @override
  Future<void> deleteSession(String id) async {
    if (removeFirst) await super.deleteSession(id);
    throw const FileSystemException('simulated deletion failure');
  }
}

final class _FakeChat extends AgentChatUseCase {
  final controller = StreamController<AgentEvent>();
  final receivedMessages = <String>[];
  var closeCount = 0;

  _FakeChat()
    : super(
        provider: _testProvider,
        catalog: const TableCatalog([]),
        dataSource: _FakeDataSource(),
      );

  @override
  void close() => closeCount++;

  @override
  Stream<AgentEvent> run(AgentSession session, String message) {
    receivedMessages.add(message);
    session.addUserMessage(message);
    return controller.stream;
  }
}

final class _FakeDataSource extends AgentReadOnlyDataSource {
  Future<TableCatalog>? _firstCatalog;

  _FakeDataSource({this._firstCatalog}) : super(ConfigUtil());

  @override
  Future<TableCatalog> getCatalog() async {
    final firstCatalog = _firstCatalog;
    _firstCatalog = null;
    return firstCatalog == null ? const TableCatalog([]) : await firstCatalog;
  }
}

final class _MemoryConfigUtil extends ConfigUtil {
  final _data = <String, dynamic>{
    'database': 'acore_world',
    'agent_base_url': 'https://example.test/v1',
    'agent_api_key': 'test-key',
    'agent_model': 'test-model',
  };

  @override
  Future<Map<String, dynamic>> load() async => Map.of(_data);

  @override
  Future<void> update(Map<String, dynamic> values) async =>
      _data.addAll(values);
}

final class _PendingTool extends AgentTool {
  final started = Completer<void>();
  final result = Completer<String>();

  @override
  String get description => 'Waits for a result.';

  @override
  Map<String, Object?> get inputSchema => const {'type': 'object'};

  @override
  String get name => 'pending_tool';

  @override
  Future<String> call(Map<String, Object?> arguments) {
    started.complete();
    return result.future;
  }
}
