import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:crypto/crypto.dart';
import 'package:foxy/feature/agent/model/agent_chat_session.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:path/path.dart' as p;

/// JSONL-backed persistence for agent chat sessions.
///
/// One append-only file per session under
/// `<app dir>/data/session/<world database>/<id>.jsonl`. Sessions of different
/// world databases stay apart, so a chat started on one server never shows up
/// while another one is connected.
/// Line kinds:
/// - `{"type":"session", ...}`: session header;
/// - `{"type":"message", "role": ..., "text": ...}`: UI transcript row,
///   optionally carrying an `item` to replay with it;
/// - `{"type":"tool_result", ...}`: transcript-only result from a partial round;
/// - `{"type":"item", "item": {...}}`: protocol `input` item, replayed on load
///   to continue the conversation.
/// Generated titles use a `.title` file so listing does not scan the transcript.
///
/// Appends are serialized through [_pending]; a partially written trailing
/// line (hard kill during a write) is ignored on load. User messages and
/// tool calls whose corresponding protocol items were lost are repaired on load.
class AgentSessionStore {
  static const _fileExtension = '.jsonl';
  static const _titleExtension = '.title';

  /// Explicit session directory. When null the directory is derived from the
  /// app directory and the connected world database.
  final Directory? _explicitRoot;
  final Directory _baseRoot;
  final String? Function() _worldDatabase;

  Directory? _resolvedRoot;
  String? _resolvedWorldDatabase;

  Future<void> _pending = Future.value();

  AgentSessionStore({Directory? root, String? Function()? worldDatabase})
    : _explicitRoot = root,
      _baseRoot = root ?? _resolveDefaultRoot(),
      _worldDatabase = worldDatabase ?? _currentWorldDatabase {
    if (_explicitRoot == null) {
      _resolvedWorldDatabase = _worldDatabase();
      _resolvedRoot = _resolveRoot(_resolvedWorldDatabase);
    }
  }

  /// Directory holding the sessions of the connected world database.
  Directory get _root {
    final explicit = _explicitRoot;
    if (explicit != null) return explicit;
    final worldDatabase = _worldDatabase();
    if (_resolvedRoot == null || _resolvedWorldDatabase != worldDatabase) {
      _resolvedRoot = _resolveRoot(worldDatabase);
      _resolvedWorldDatabase = worldDatabase;
    }
    return _resolvedRoot!;
  }

  Future<void> appendItem(
    String id,
    Map<String, Object?> item, {
    bool toolFailed = false,
  }) => _enqueue(
    () => _appendLine(id, {
      'type': 'item',
      'item': item,
      if (toolFailed) 'toolFailed': true,
    }),
  );

  Future<void> appendMessage(
    String id,
    AgentChatRole role,
    String text, {
    int? durationMs,
    String? contextLabel,
    String? toolCallId,
    Map<String, Object?>? inputItem,
  }) => _enqueue(
    () => _appendLine(id, {
      'type': 'message',
      'role': role.name,
      'text': text,
      'durationMs': ?durationMs,
      'contextLabel': ?contextLabel,
      'toolCallId': ?toolCallId,
      'item': ?inputItem,
    }),
  );

  Future<void> appendToolResult(
    String id,
    String callId,
    String output, {
    required bool isError,
  }) => _enqueue(
    () => _appendLine(id, {
      'type': 'tool_result',
      'call_id': callId,
      'output': output,
      if (isError) 'toolFailed': true,
    }),
  );

  Future<void> createSession(String id) => _enqueue(
    () => _appendLine(id, {
      'type': 'session',
      'id': id,
      'createdAt': DateTime.now().toIso8601String(),
    }),
  );

  /// Deletes the session and its title. Unlike appends this rethrows so the
  /// UI can surface it.
  Future<void> deleteSession(String id) => _enqueue(() async {
    final file = _fileOf(id);
    if (await file.exists()) await file.delete();
    final titleFile = _titleFileOf(id);
    if (await titleFile.exists()) await titleFile.delete();
  }, propagateError: true);

  /// Lists session metadata, newest first. Reads only the file head needed to
  /// derive the title; full content loads on demand via [load].
  Future<List<AgentChatSessionMeta>> list() async {
    await _pending;
    if (!await _root.exists()) return const [];
    final files = (await _root.list().toList())
        .whereType<File>()
        .where((file) => file.path.endsWith(_fileExtension))
        .toList();
    final metas = await Future.wait(files.map(_readMeta));
    final present = metas.whereType<AgentChatSessionMeta>().toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return present;
  }

  /// Loads one session, or `null` when the file does not exist.
  Future<AgentChatSession?> load(String id) async {
    await _pending;
    final file = _fileOf(id);
    if (!await file.exists()) return null;
    final List<String> lines;
    try {
      lines = await file.readAsLines();
    } catch (error) {
      LoggerUtil.instance.e('read agent session failed: $error');
      return null;
    }
    final entries = lines
        .map(_decodeLine)
        .whereType<Map<String, Object?>>()
        .toList();
    final messages = _readMessages(entries);
    final items = entries
        .map((entry) => entry['item'])
        .whereType<Map<String, Object?>>()
        .map((item) => Map<String, Object?>.from(item))
        .toList();
    _repairTrailingUserItem(entries, items);
    final firstUser = messages.firstWhereOrNull(
      (message) =>
          message.role == AgentChatRole.user && message.text.trim().isNotEmpty,
    );
    final session = AgentChatSession(
      id: id,
      title:
          await _readSavedTitle(id) ??
          (firstUser == null ? '' : AgentChatSession.titleFrom(firstUser.text)),
    );
    session.messages.addAll(messages);
    session.session.addItems(_repairInterruptedToolCalls(id, items));
    return session;
  }

  Future<void> saveTitle(String id, String title) => _enqueue(() async {
    if (!await _fileOf(id).exists()) return;
    final file = _titleFileOf(id);
    final temporaryFile = File('${file.path}.tmp');
    await temporaryFile.writeAsString(title, flush: true);
    await temporaryFile.rename(file.path);
  });

  Future<void> _appendLine(String id, Map<String, Object?> line) async {
    if (!await _root.exists()) {
      await _root.create(recursive: true);
    }
    await _fileOf(id).writeAsString(
      '${jsonEncode(line)}\n',
      mode: FileMode.append,
      flush: true,
    );
  }

  Future<void> _enqueue(
    Future<void> Function() task, {
    bool propagateError = false,
  }) {
    final next = _pending.then((_) => task());
    _pending = next.catchError((Object error) {
      LoggerUtil.instance.e('agent session persistence failed: $error');
    });
    return propagateError ? next : _pending;
  }

  File _fileOf(String id) => File(p.join(_root.path, '$id$_fileExtension'));

  List<AgentChatMessage> _readMessages(List<Map<String, Object?>> entries) {
    final messages = <AgentChatMessage>[];
    final pending = <String, AgentChatMessage>{};
    final legacy = <AgentChatMessage>[];
    for (final entry in entries) {
      if (entry['type'] == 'message') {
        final message = AgentChatMessage.fromJson(entry);
        messages.add(message);
        if (message.role == AgentChatRole.user) {
          pending.clear();
          legacy.clear();
        } else if (message.role == AgentChatRole.tool) {
          final id = entry['toolCallId'];
          if (id is String) {
            pending[id] = message;
          } else {
            legacy.add(message);
          }
        }
        continue;
      }

      // Completed rounds already store the full output in the protocol item.
      final item = entry['type'] == 'tool_result' ? entry : entry['item'];
      if (item is! Map<String, Object?>) continue;
      final id = item['call_id'];
      if (id is! String) continue;
      if (item['type'] == 'function_call' && !pending.containsKey(id)) {
        // Old transcript rows lack IDs. Match the full call in this turn.
        final label = _legacyToolLabel(item);
        final call = legacy.firstWhereOrNull((row) => row.text == label);
        if (call != null) {
          legacy.remove(call);
          pending[id] = call;
        }
      } else if (item['type'] == 'function_call_output' ||
          item['type'] == 'tool_result') {
        final call = pending.remove(id);
        final output = item['output'];
        if (call == null || output is! String) continue;
        final failure = legacy.firstWhereOrNull(
          (row) => row.text == '工具失败：$output',
        );
        if (failure != null) {
          legacy.remove(failure);
          messages.remove(failure);
        }
        call.toolResult = (
          output: output,
          isError: entry['toolFailed'] == true || failure != null,
        );
      }
    }
    return messages;
  }

  Future<AgentChatSessionMeta?> _readMeta(File file) async {
    try {
      final stat = await file.stat();
      final id = p.basenameWithoutExtension(file.path);
      return AgentChatSessionMeta(
        id: id,
        title: await _readSavedTitle(id) ?? await _readTitle(file),
        updatedAt: stat.modified,
      );
    } catch (error) {
      LoggerUtil.instance.w('read agent session meta failed: $error');
      return null;
    }
  }

  Future<String?> _readSavedTitle(String id) async {
    try {
      final file = _titleFileOf(id);
      if (!await file.exists()) return null;
      final title = (await file.readAsString()).trim();
      return title.isEmpty ? null : title;
    } catch (error) {
      LoggerUtil.instance.w('read saved agent session title failed: $error');
      return null;
    }
  }

  Future<String> _readTitle(File file) async {
    try {
      await for (final line
          in file
              .openRead()
              .transform(utf8.decoder)
              .transform(const LineSplitter())) {
        final entry = _decodeLine(line);
        if (entry == null) continue;
        if (entry['type'] != 'message' ||
            entry['role'] != AgentChatRole.user.name) {
          continue;
        }
        final text = entry['text'];
        if (text is String && text.trim().isNotEmpty) {
          return AgentChatSession.titleFrom(text);
        }
      }
    } catch (error) {
      LoggerUtil.instance.w('read agent session title failed: $error');
    }
    return '';
  }

  List<Map<String, Object?>> _repairInterruptedToolCalls(
    String id,
    List<Map<String, Object?>> items,
  ) {
    final outputIds = {
      for (final item in items)
        if (item['type'] == 'function_call_output') item['call_id'],
    };
    final replay = <Map<String, Object?>>[];
    final interrupted = <Map<String, Object?>>[];
    var repairedCount = 0;
    for (final item in items) {
      // A later user message or a Foxy run diagnostic ends the tool round.
      if (item['role'] == 'user' ||
          (item['role'] == 'assistant' && item['type'] == null)) {
        replay.addAll(interrupted);
        interrupted.clear();
      }
      replay.add(item);
      final callId = item['call_id'];
      if (item['type'] == 'function_call' &&
          callId is String &&
          !outputIds.contains(callId)) {
        interrupted.add({
          'type': 'function_call_output',
          'call_id': callId,
          'output': 'Tool execution was interrupted before a result was saved.',
        });
        repairedCount++;
      }
    }
    replay.addAll(interrupted);
    if (repairedCount > 0) {
      LoggerUtil.instance.w(
        'recovered $repairedCount interrupted tool calls in agent session $id',
      );
    }
    return replay;
  }

  /// Synthesizes the protocol user item for a trailing user message that was
  /// persisted before the run could append its item (crash between send and
  /// the first model round).
  void _repairTrailingUserItem(
    List<Map<String, Object?>> entries,
    List<Map<String, Object?>> items,
  ) {
    for (final entry in entries.reversed) {
      // The protocol item is stored on or after its transcript row.
      final item = entry['item'];
      if (item is Map<String, Object?> && item['role'] == 'user') return;
      if (entry['type'] == 'message' &&
          entry['role'] == AgentChatRole.user.name) {
        final message = AgentChatMessage.fromJson(entry);
        items.add({'role': 'user', 'content': message.text});
        return;
      }
    }
  }

  /// Session directory of the connected world database. Without a database
  /// the sessions stay directly under the session root.
  Directory _resolveRoot(String? worldDatabase) {
    if (worldDatabase == null || worldDatabase.isEmpty) return _baseRoot;
    final bucket = Directory(
      p.join(_baseRoot.path, _bucketName(worldDatabase)),
    );
    _moveLegacySessions(_baseRoot, bucket);
    return bucket;
  }

  File _titleFileOf(String id) =>
      File(p.join(_root.path, '$id$_titleExtension'));

  static Map<String, Object?> diagnosticInputItem(FoxyMessage label) => {
    'role': 'assistant',
    'content': FoxyTexts.chinese.assistant.agent.foxyRunDiagnostic(
      FoxyTexts.chinese.resolve(label),
    ),
  };

  /// Folder name of a world database: a readable prefix plus a hash, so
  /// names that differ only in case or punctuation keep their own folder.
  static String _bucketName(String worldDatabase) {
    final safe = worldDatabase.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
    final digest = sha1.convert(utf8.encode(worldDatabase)).toString();
    return '${safe.isEmpty ? 'db' : safe}-${digest.substring(0, 8)}';
  }

  static String? _currentWorldDatabase() => Database.instance.config?.database;

  static Map<String, Object?>? _decodeLine(String line) {
    final trimmed = line.trim();
    if (trimmed.isEmpty) return null;
    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is Map<String, Object?>) return decoded;
    } on FormatException {
      // A partially written trailing line is expected after a hard kill.
    }
    return null;
  }

  static String? _legacyToolLabel(Map<String, Object?> item) {
    final name = item['name'];
    if (name is! String) return null;
    final raw = item['arguments'];
    final arguments = raw is String ? _decodeLine(raw) : raw;
    if (arguments is! Map<String, Object?>) return null;
    return arguments.isEmpty ? '调用 $name' : '调用 $name ${jsonEncode(arguments)}';
  }

  /// Moves sessions written before the per-database folders existed into the
  /// folder of the world database that is connected at that moment.
  static void _moveLegacySessions(Directory base, Directory bucket) {
    if (bucket.existsSync() || !base.existsSync()) return;
    final List<File> legacyFiles;
    try {
      legacyFiles = base
          .listSync()
          .whereType<File>()
          .where(
            (file) =>
                file.path.endsWith(_fileExtension) ||
                file.path.endsWith(_titleExtension),
          )
          .toList();
    } on FileSystemException catch (error) {
      LoggerUtil.instance.w('list legacy agent sessions failed: $error');
      return;
    }
    if (legacyFiles.isEmpty) return;
    try {
      bucket.createSync(recursive: true);
      for (final file in legacyFiles) {
        file.renameSync(p.join(bucket.path, p.basename(file.path)));
      }
    } on FileSystemException catch (error) {
      LoggerUtil.instance.w('move legacy agent sessions failed: $error');
    }
  }

  static Directory _resolveDefaultRoot() {
    final appPath = Directory.current.path;
    final root = Directory(p.join(appPath, 'data', 'session'));
    final legacyRoot = Directory(p.join(appPath, 'session'));
    if (root.existsSync() || !legacyRoot.existsSync()) return root;

    try {
      root.parent.createSync(recursive: true);
      return legacyRoot.renameSync(root.path);
    } on FileSystemException catch (error) {
      if (root.existsSync()) return root;
      LoggerUtil.instance.w('move agent session directory failed: $error');
      return legacyRoot;
    }
  }
}
