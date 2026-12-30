import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/agent/model/agent_chat_session.dart';
import 'package:foxy/feature/agent/storage/agent_session_store.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory tempDir;
  late AgentSessionStore store;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('foxy_agent_session_test');
    store = AgentSessionStore(root: Directory('${tempDir.path}/session'));
  });

  tearDown(() async {
    await tempDir.delete(recursive: true);
  });

  test('moves the legacy session directory into data/session', () async {
    await store.createSession('s1');
    await store.appendMessage('s1', AgentChatRole.user, '原始问题');
    await store.appendItem('s1', {'role': 'user', 'content': '原始问题'});
    await store.appendItem('s1', {'type': 'function_call', 'call_id': 'c1'});
    await store.appendItem('s1', {
      'type': 'function_call_output',
      'call_id': 'c1',
      'output': '结果',
    });
    await store.saveTitle('s1', '生成标题');

    final previousDir = Directory.current;
    final AgentSessionStore migrated;
    try {
      Directory.current = tempDir;
      migrated = AgentSessionStore();
    } finally {
      Directory.current = previousDir;
    }

    expect(Directory(p.join(tempDir.path, 'session')).existsSync(), isFalse);
    expect((await migrated.list()).single.title, '生成标题');
    final loaded = (await migrated.load('s1'))!;
    expect(loaded.messages.single.text, '原始问题');
    expect(loaded.session.items.last['call_id'], 'c1');

    await migrated.createSession('s2');
    expect(
      File(p.join(tempDir.path, 'data', 'session', 's2.jsonl')).existsSync(),
      isTrue,
    );
  });

  test('round-trips messages and items with a legacy session ID', () async {
    const id = '0123456789abcdef0123456789abcdef';
    await store.createSession(id);
    await store.appendMessage(id, AgentChatRole.user, '掉落亚麻布的 10 级以下生物');
    await store.appendItem(id, {'role': 'user', 'content': '掉落亚麻布的 10 级以下生物'});
    await store.appendMessage(id, AgentChatRole.assistant, '我先查一下。');
    await store.appendItem(id, {
      'type': 'function_call',
      'call_id': 'c1',
      'name': 'query_rows',
      'arguments': '{}',
    });
    await store.appendItem(id, {
      'type': 'function_call_output',
      'call_id': 'c1',
      'output': '结果',
    });

    expect((await store.list()).single.id, id);
    final loaded = await store.load(id);

    expect(loaded, isNotNull);
    expect(loaded!.title, '掉落亚麻布的 10 级以下生物');
    expect(loaded.messages.map((message) => message.role), [
      AgentChatRole.user,
      AgentChatRole.assistant,
    ]);
    expect(loaded.session.items.map((item) => item['type']), [
      null,
      'function_call',
      'function_call_output',
    ]);
  });

  test(
    'legacy calls recover matching results only within their own turn',
    () async {
      const title = '调用 query_rows {"id":2}';
      await store.createSession('s1');
      await store.appendMessage('s1', AgentChatRole.tool, title);
      await store.appendMessage('s1', AgentChatRole.user, '再查一次');
      await store.appendMessage('s1', AgentChatRole.tool, title);
      await store.appendMessage('s1', AgentChatRole.tool, '工具失败：查询超时');
      await store.appendItem('s1', {
        'type': 'function_call',
        'call_id': 'c1',
        'name': 'query_rows',
        'arguments': '{"id": 2}',
      });
      await store.appendItem('s1', {
        'type': 'function_call_output',
        'call_id': 'c1',
        'output': '查询超时',
      });

      final messages = (await store.load('s1'))!.messages;
      expect(messages, hasLength(3));
      expect(messages.first.toolResult?.output, isNull);
      expect(messages.last.text, title);
      expect(messages.last.toolResult?.output, '查询超时');
      expect(messages.last.toolFailed, isTrue);
    },
  );

  test('list derives titles and orders by recency', () async {
    await store.createSession('s1');
    await store.appendMessage('s1', AgentChatRole.user, '第一个会话');
    await store.createSession('s2');
    await store.appendMessage('s2', AgentChatRole.user, '第二个会话');

    final metas = await store.list();

    expect(metas.map((meta) => meta.id), ['s2', 's1']);
    expect(metas.first.title, '第二个会话');
  });

  test('restores generated titles in the list and transcript', () async {
    await store.createSession('s1');
    await store.appendMessage('s1', AgentChatRole.user, '原始问题');
    await store.saveTitle('s1', '生成标题');

    final reopened = AgentSessionStore(
      root: Directory('${tempDir.path}/session'),
    );
    expect((await reopened.list()).single.title, '生成标题');
    expect((await reopened.load('s1'))!.title, '生成标题');

    await reopened.deleteSession('s1');
    await reopened.saveTitle('s1', '删除后返回的标题');
    await reopened.createSession('s1');
    final unnamed = (await reopened.list()).single;
    expect(unnamed.title, isEmpty);
    expect(unnamed.displayTitle(FoxyTexts.chinese), '新会话');
    expect(unnamed.displayTitle(FoxyTexts.english), 'New Session');
  });

  test('ignores a partially written trailing line', () async {
    await store.createSession('s1');
    await store.appendMessage('s1', AgentChatRole.user, 'hello');
    final file = File('${tempDir.path}/session/s1.jsonl');
    await file.writeAsString(
      '{"type":"message","role":"assist',
      mode: FileMode.append,
    );

    final loaded = await store.load('s1');

    expect(loaded!.messages, hasLength(1));
    expect(loaded.messages.single.text, 'hello');
  });

  test('repairs a user message without its protocol item', () async {
    await store.createSession('s1');
    await store.appendMessage('s1', AgentChatRole.user, 'hello');

    final loaded = await store.load('s1');

    expect(loaded!.session.items, [
      {'role': 'user', 'content': 'hello'},
    ]);
  });

  test('repairs only the missing item for a repeated user message', () async {
    const user = {'role': 'user', 'content': 'hello'};
    const answer = {'role': 'assistant', 'content': 'hi'};
    await store.createSession('s1');
    await store.appendMessage('s1', AgentChatRole.user, 'hello');
    await store.appendItem('s1', user);
    await store.appendMessage(
      's1',
      AgentChatRole.assistant,
      'hi',
      inputItem: answer,
    );
    await store.appendMessage('s1', AgentChatRole.user, 'hello');

    final repaired = (await store.load('s1'))!;
    expect(repaired.session.items, [user, answer, user]);

    await store.appendItem('s1', user);
    final complete = (await store.load('s1'))!;
    expect(complete.session.items, repaired.session.items);
  });

  test(
    'repairs unanswered tool calls when replaying a saved session',
    () async {
      const user = {'role': 'user', 'content': 'query'};
      const completed = {'type': 'function_call', 'call_id': 'completed'};
      const output = {
        'type': 'function_call_output',
        'call_id': 'completed',
        'output': 'result',
      };
      const reasoning = {'type': 'reasoning', 'id': 'rs_1', 'summary': []};
      const interrupted = {'type': 'function_call', 'call_id': 'interrupted'};
      const diagnostic = {'role': 'assistant', 'content': 'Foxy 运行诊断：本轮未完成'};
      const followUp = {'role': 'user', 'content': 'retry'};
      const lastCall = {
        'type': 'function_call',
        'call_id': 'interrupted_again',
      };
      const interruption =
          'Tool execution was interrupted before a result was saved.';
      await store.createSession('s1');
      await store.appendMessage(
        's1',
        AgentChatRole.user,
        'query',
        inputItem: user,
      );
      await store.appendMessage('s1', AgentChatRole.tool, '调用 query_sql');
      for (final item in [
        completed,
        reasoning,
        interrupted,
        output,
        diagnostic,
        followUp,
        lastCall,
      ]) {
        await store.appendItem('s1', item);
      }

      final restored = (await store.load('s1'))!;

      expect(restored.session.items, [
        user,
        completed,
        reasoning,
        interrupted,
        output,
        {
          'type': 'function_call_output',
          'call_id': 'interrupted',
          'output': interruption,
        },
        diagnostic,
        followUp,
        lastCall,
        {
          'type': 'function_call_output',
          'call_id': 'interrupted_again',
          'output': interruption,
        },
      ]);
      expect(restored.messages.last.text, '调用 query_sql');
    },
  );

  test('delete removes the session file', () async {
    await store.createSession('s1');

    await store.deleteSession('s1');

    expect(await store.load('s1'), isNull);
    expect(await store.list(), isEmpty);
  });

  /// Builds a store whose session directory is derived from [appDir], the way
  /// the running app derives it from the current working directory.
  AgentSessionStore createStore(
    Directory appDir,
    String? Function() worldDatabase,
  ) {
    final previousDir = Directory.current;
    try {
      Directory.current = appDir;
      return AgentSessionStore(worldDatabase: worldDatabase);
    } finally {
      Directory.current = previousDir;
    }
  }

  test('keeps the sessions of different world databases apart', () async {
    String? worldDatabase = 'acore_world';
    final store = createStore(tempDir, () => worldDatabase);

    await store.createSession('s1');
    await store.appendMessage('s1', AgentChatRole.user, 'A 库的问题');
    expect((await store.list()).single.id, 's1');

    worldDatabase = 'acore_test';
    expect(await store.list(), isEmpty);

    worldDatabase = 'acore_world';
    expect((await store.list()).single.id, 's1');
    expect((await store.load('s1'))!.messages.single.text, 'A 库的问题');
  });

  test('moves sessions written before the per-database folders into the connected database folder', () async {
    final base = Directory(p.join(tempDir.path, 'data', 'session'));
    await base.create(recursive: true);
    await File(p.join(base.path, 's1.jsonl'))
        .writeAsString('{"type":"session","id":"s1"}\n');
    await File(p.join(base.path, 's1.title')).writeAsString('旧会话');

    final store = createStore(tempDir, () => 'acore_world');

    expect((await store.list()).single.title, '旧会话');
    final folders = base.listSync().whereType<Directory>().toList();
    expect(folders, hasLength(1));
    expect(
      folders.single.listSync().whereType<File>().map(
        (file) => p.basename(file.path),
      ),
      containsAll(['s1.jsonl', 's1.title']),
    );
  });

  test('keeps world database names that differ only in case apart', () async {
    String? worldDatabase = 'Acore_World';
    final store = createStore(tempDir, () => worldDatabase);

    await store.createSession('s1');

    worldDatabase = 'acore_world';
    expect(await store.list(), isEmpty);

    worldDatabase = 'Acore_World';
    expect((await store.list()).single.id, 's1');
  });

  test(
    'creates a folder for a world database name with unsupported characters',
    () async {
      final store = createStore(tempDir, () => 'my world/db');

      await store.createSession('s1');

      expect((await store.list()).single.id, 's1');
      final base = Directory(p.join(tempDir.path, 'data', 'session'));
      final folders = base.listSync().whereType<Directory>().toList();
      expect(folders, hasLength(1));
      expect(p.basename(folders.single.path), startsWith('my_world_db'));
    },
  );
}
