import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:foxy/feature/agent/model/agent_chat_session.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/agent/storage/agent_session_store.dart';
import 'package:foxy/feature/agent/use_case/agent_chat_use_case.dart';
import 'package:foxy/feature/agent/use_case/agent_read_only_data_source.dart';
import 'package:foxy/feature/agent/use_case/agent_session_title_generator.dart';
import 'package:foxy/feature/agent/use_case/load_record_context_summary_use_case.dart';
import 'package:foxy/feature/agent/view_model/agent_provider_state_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';
import 'package:uuid/uuid.dart';

/// Creates the chat runner for one send. Injectable so tests can script agent
/// events without a provider.
typedef AgentChatFactory = AgentChatUseCase Function({
  required AgentProviderConfig provider,
  required TableCatalog catalog,
  required ReadOnlyDataSource dataSource,
});

typedef AgentTitleGenerator = Future<String?> Function(
  AgentProviderConfig provider,
  String message,
);

/// State for the AI agent page: session list, active conversation, streaming
/// run state and provider settings.
///
/// Sessions persist as JSONL files (see [AgentSessionStore]); the list holds
/// lightweight metadata and content loads lazily when a session is selected.
class AgentViewModel with FieldControllerMixin {
  static const _summaryWaitTimeout = Duration(milliseconds: 1500);
  static String get _defaultTitle =>
      FoxyTexts.chinese.resolve(FoxyMsg.metadataAgentViewModelNewSession);

  final AgentProviderStateViewModel _providerState;

  final AgentReadOnlyDataSource _dataSource;

  final LoadRecordContextSummaryUseCase _recordSummaryLoader;

  final AgentChatFactory _chatFactory;

  final AgentTitleGenerator _titleGenerator;

  final AgentSessionStore _sessionStore;

  final DateTime Function() _now;

  final sessions = signal<List<AgentChatSessionMeta>>([]);

  final activeSessionId = signal<String?>(null);

  final messages = signal<List<AgentChatMessage>>([]);

  final attachedContext = signal<AgentRecordContext?>(null);

  late final running = computed(() => _activeRun != null);

  final ready = signal(false);

  late final draftController = registerController(StringFieldController());

  final Map<String, AgentChatSession> _loaded = {};
  final Set<String> _deleting = {};
  final Map<String?, String> _drafts = {};
  final Map<String?, AgentRecordContext> _attachedContexts = {};

  final _runs = signal<Map<String, _AgentRun>>(const {});

  var _selectionToken = 0;
  var _summaryRequestToken = 0;
  Future<Map<String, String>>? _pendingSummaryFuture;

  var _initialized = false;

  AgentViewModel({
    AgentProviderStateViewModel? providerState,
    AgentReadOnlyDataSource? dataSource,
    LoadRecordContextSummaryUseCase? recordSummaryLoader,
    AgentChatFactory? chatFactory,
    this._titleGenerator = AgentSessionTitleGenerator.generate,
    AgentSessionStore? sessionStore,
    DateTime Function()? now,
  }) : _providerState =
           providerState ?? GetIt.instance.get<AgentProviderStateViewModel>(),
       _dataSource =
           dataSource ?? GetIt.instance.get<AgentReadOnlyDataSource>(),
       _recordSummaryLoader =
           recordSummaryLoader ??
           LoadRecordContextSummaryUseCase(
             dataSource:
                 dataSource ?? GetIt.instance.get<AgentReadOnlyDataSource>(),
           ),
       _chatFactory = chatFactory ?? _createChat,
       _sessionStore = sessionStore ?? GetIt.instance.get<AgentSessionStore>(),
       _now = now ?? DateTime.now;

  AgentChatSession? get activeSession {
    final id = activeSessionId.value;
    if (id == null) return null;
    return _loaded[id];
  }

  String? get activeTitle {
    final id = activeSessionId.value;
    if (id == null) return null;
    return sessions.value.where((meta) => meta.id == id).firstOrNull?.title;
  }

  Signal<AgentProviderConfig?> get provider => _providerState.provider;

  Iterable<String> get runningSessionIds => _runs.value.keys;

  _AgentRun? get _activeRun => _runs.value[activeSessionId.value];

  void clearRecordContext() {
    _summaryRequestToken++;
    _pendingSummaryFuture = null;
    _attachedContexts.remove(activeSessionId.value);
    attachedContext.value = null;
  }

  Future<void> deleteSession(String id) async {
    if (_runs.value.containsKey(id) || !_deleting.add(id)) return;
    try {
      await _sessionStore.deleteSession(id);
    } on FileSystemException {
      // The transcript may already be gone if title removal failed.
      final remaining = await _sessionStore.list();
      if (!remaining.any((session) => session.id == id)) {
        await _removeSession(id);
      }
      rethrow;
    } finally {
      _deleting.remove(id);
    }
    await _removeSession(id);
  }

  void dispose() {
    _selectionToken++;
    _summaryRequestToken++;
    _pendingSummaryFuture = null;
    final runs = _runs.value.values;
    _runs.value = const {};
    runs.forEach(_closeRun);
    disposeControllers();
  }

  Future<void> initSignals() async {
    if (_initialized) return;
    _initialized = true;
    final selectionToken = _selectionToken;
    try {
      await _providerState.load();
    } catch (error) {
      LoggerUtil.instance.e('load agent provider config failed: $error');
    }
    try {
      sessions.value = await _sessionStore.list();
    } catch (error) {
      LoggerUtil.instance.e('list agent sessions failed: $error');
    }
    final latest = sessions.value.firstOrNull;
    if (latest != null &&
        selectionToken == _selectionToken &&
        attachedContext.value == null) {
      await selectSession(latest.id);
    }
    ready.value = true;
  }

  bool isReasoningInProgress(AgentChatMessage message) =>
      identical(_activeRun?.reasoning, message);

  bool isToolInProgress(AgentChatMessage message) =>
      _activeRun?.pendingToolCalls.values.contains(message) ?? false;

  Future<void> selectSession(String id) async {
    if (_deleting.contains(id)) return;
    final cached = _loaded[id];
    if (cached != null) {
      _activateSession(cached);
      return;
    }
    final token = ++_selectionToken;
    AgentChatSession? loaded;
    try {
      loaded = await _sessionStore.load(id);
    } catch (error) {
      LoggerUtil.instance.e('load agent session failed: $error');
      return;
    }
    if (token != _selectionToken ||
        loaded == null ||
        _deleting.contains(id) ||
        !sessions.value.any((session) => session.id == id)) {
      return;
    }
    _loaded[id] = loaded;
    _activateSession(loaded);
  }

  Future<void> send({FoxyTexts? texts}) async {
    if (!ready.value ||
        running.value ||
        _deleting.contains(activeSessionId.value)) {
      return;
    }
    final config = provider.value;
    final text = draftController.collect().trim();
    if (config == null || text.isEmpty) return;

    final recordContext = attachedContext.value;
    final pendingSummary = recordContext != null && recordContext.loadingSummary
        ? _pendingSummaryFuture
        : null;
    if (recordContext != null) {
      _summaryRequestToken++;
      _pendingSummaryFuture = null;
      _attachedContexts.remove(activeSessionId.value);
      _attachedContexts.remove(null);
      attachedContext.value = null;
    }

    final session = activeSession ?? _createSession();
    draftController.init('');
    final firstMessage = session.messages.isEmpty;
    if (firstMessage) {
      session.title = AgentChatSession.titleFrom(text);
    }
    final contextLabel = recordContext?.displayLabelFor(
      texts ?? FoxyTexts.chinese,
    );
    session.messages.add(
      AgentChatMessage(
        role: AgentChatRole.user,
        text: text,
        contextLabel: contextLabel,
      ),
    );
    final run = _AgentRun(session, texts ?? FoxyTexts.chinese);
    run.assistant = _appendAssistant(run);
    run.persistedItemCount = session.session.items.length;
    _runs.value = {..._runs.value, session.id: run};
    _touch(session);
    unawaited(
      _sessionStore.appendMessage(
        session.id,
        AgentChatRole.user,
        text,
        contextLabel: contextLabel,
      ),
    );
    final titleSource = recordContext == null
        ? text
        : '${recordContext.displayLabel}：$text';
    if (firstMessage) unawaited(_nameSession(session, config, titleSource));

    var promptForModel = recordContext == null
        ? text
        : recordContext.buildPrompt(text);
    try {
      if (recordContext != null && pendingSummary != null) {
        final summary = await pendingSummary
            .timeout(_summaryWaitTimeout, onTimeout: () => const {})
            .catchError((Object _) => const <String, String>{});
        if (!_isCurrentRun(run)) return;
        if (summary.isNotEmpty) {
          promptForModel = recordContext
              .copyWith(summaryFields: summary, loadingSummary: false)
              .buildPrompt(text);
        }
      }
      final catalog = await _dataSource.getCatalog();
      if (!_isCurrentRun(run)) return;
      final chat = _chatFactory(
        provider: config,
        catalog: catalog,
        dataSource: _dataSource,
      );
      run.chat = chat;
      run.subscription = chat
          .run(session.session, promptForModel)
          .listen(
            (event) => _handleEvent(event, run),
            onError: (Object error) {
              LoggerUtil.instance.e('agent run failed: $error');
              _failRun(run, error);
            },
            onDone: () => _finishRun(run),
            cancelOnError: true,
          );
    } catch (error) {
      if (!_isCurrentRun(run)) return;
      // Startup can fail before the chat adds the user message to its input.
      if (session.session.items.length == run.persistedItemCount) {
        session.session.addUserMessage(promptForModel);
      }
      _failRun(run, error);
    }
  }

  void startNewSession() => _activateSession(null);

  /// Starts a fresh blank session and attaches [context] above the composer,
  /// loading its key-field summary in the background.
  void startSessionWithContext(AgentRecordContext context) {
    _activateSession(null);
    draftController.init('');
    _drafts.remove(null);
    final shouldLoadSummary =
        context.keyValues.isNotEmpty && context.summaryFields.isEmpty;
    final initial = shouldLoadSummary
        ? context.copyWith(loadingSummary: true)
        : context;
    _attachedContexts[null] = initial;
    attachedContext.value = initial;
    final token = ++_summaryRequestToken;
    if (!shouldLoadSummary) {
      _pendingSummaryFuture = null;
      return;
    }
    _pendingSummaryFuture = _loadContextSummary(initial, token);
  }

  void stop() {
    final run = _activeRun;
    if (run != null) _finishRun(run);
  }

  void _activateSession(AgentChatSession? session) {
    _selectionToken++;
    final previousId = activeSessionId.value;
    final nextId = session?.id;
    if (previousId != nextId) {
      _drafts[previousId] = draftController.collect();
      draftController.init(_drafts[nextId] ?? '');
    }
    activeSessionId.value = nextId;
    attachedContext.value = _attachedContexts[nextId];
    messages.value = session == null ? const [] : List.of(session.messages);
  }

  AgentChatMessage _appendAssistant(_AgentRun run) {
    final message = AgentChatMessage(role: AgentChatRole.assistant, text: '');
    run.session.messages.add(message);
    return message;
  }

  AgentChatMessage _appendReasoning(
    _AgentRun run, {
    bool beforeAssistant = false,
  }) {
    final reasoning = AgentChatMessage(role: AgentChatRole.reasoning, text: '');
    final messages = run.session.messages;
    final assistant = run.assistant;
    if (beforeAssistant && assistant != null) {
      messages.insert(messages.indexOf(assistant), reasoning);
    } else {
      _persistAssistantSegment(run);
      messages.add(reasoning);
    }
    run.reasoningStartedAt = _now();
    return reasoning;
  }

  /// Drops the active assistant bubble when it never received text, so a
  /// tool-only segment leaves no empty bubble behind.
  void _clearEmptyAssistant(_AgentRun run) {
    final assistant = run.assistant;
    run.assistant = null;
    if (assistant == null || assistant.text.isNotEmpty) return;
    run.session.messages.remove(assistant);
  }

  void _closeRun(_AgentRun run) {
    unawaited(run.subscription?.cancel());
    run.chat?.close();
    _persistNewItems(run);
    // A canceled round may have returned some results without committing
    // protocol items. Keep those visible without replaying an incomplete round.
    unawaited(
      Future.wait(
        run.unsavedToolResults.values.map(
          (result) => _sessionStore.appendToolResult(
            run.session.id,
            result.callId,
            result.output,
            isError: result.isError,
          ),
        ),
      ),
    );
    _persistReasoningSegment(run);
  }

  String _compactArguments(Map<String, Object?> arguments) {
    if (arguments.isEmpty) return '';
    return ' ${jsonEncode(arguments)}';
  }

  AgentChatSession _createSession() {
    final id = const Uuid().v4();
    final session = AgentChatSession(id: id, title: _defaultTitle);
    _loaded[id] = session;
    _activateSession(session);
    _drafts.remove(null);
    unawaited(_sessionStore.createSession(id));
    return session;
  }

  void _failRun(_AgentRun run, Object error) {
    if (!_isCurrentRun(run)) return;
    _persistReasoningSegment(run);
    _persistAssistantSegment(run);
    _persistNewItems(run);

    final label = FoxyTexts.msg.assistant.agent.roundNotCompleted(
      FoxyExceptions.describe(error),
    );
    final text = run.texts.resolve(label);
    // The model's replay context is independent of community translations.
    final item = <String, Object?>{
      'role': 'assistant',
      'content': FoxyTexts.chinese.assistant.agent.foxyRunDiagnostic(
        FoxyTexts.chinese.resolve(label),
      ),
    };
    final session = run.session;
    session.messages.add(
      AgentChatMessage(role: AgentChatRole.error, text: text, label: label),
    );
    session.session.addItems([item]);
    // Save the transcript and context together so a restored session replays
    // the same diagnostic in the same position.
    run.persistedItemCount++;
    unawaited(
      _sessionStore.appendMessage(
        session.id,
        AgentChatRole.error,
        text,
        inputItem: item,
      ),
    );
    _finishRun(run, failed: true);
  }

  void _finishRun(_AgentRun run, {bool failed = false}) {
    if (!_isCurrentRun(run)) return;
    _closeRun(run);
    final assistant = run.assistant;
    _clearEmptyAssistant(run);
    if (!run.hasText && !failed) {
      final label = FoxyTexts.msg.assistant.agent.noReply;
      final fallback = run.texts.resolve(label);
      run.session.messages.add(
        AgentChatMessage(
          role: AgentChatRole.assistant,
          text: fallback,
          label: label,
        ),
      );
      unawaited(
        _sessionStore.appendMessage(
          run.session.id,
          AgentChatRole.assistant,
          fallback,
        ),
      );
    } else if (assistant != null && assistant.text.isNotEmpty) {
      unawaited(
        _sessionStore.appendMessage(
          run.session.id,
          AgentChatRole.assistant,
          assistant.text,
        ),
      );
    }
    _runs.value = {..._runs.value}..remove(run.session.id);
    _publish(run.session);
  }

  void _handleEvent(AgentEvent event, _AgentRun run) {
    if (!_isCurrentRun(run)) return;
    switch (event) {
      case AgentReasoningStartedEvent():
        _persistReasoningSegment(run);
        run.reasoning = _appendReasoning(run);
        _publish(run.session);
      case AgentReasoningDeltaEvent(:final text):
        final reasoning = run.reasoning ??= _appendReasoning(run);
        reasoning.text += text;
        _publish(run.session);
      case AgentReasoningDoneEvent(:final text):
        if (text.isNotEmpty) {
          final reasoning = run.reasoning ??= _appendReasoning(
            run,
            beforeAssistant: true,
          );
          reasoning.text = text;
        }
        _persistReasoningSegment(run);
        _publish(run.session);
      case AgentTextDeltaEvent(:final text):
        _persistReasoningSegment(run);
        final assistant = run.assistant ??= _appendAssistant(run);
        assistant.text += text;
        run.hasText = true;
        _publish(run.session);
      case AgentToolCallEvent(:final callId, :final name, :final arguments):
        _persistReasoningSegment(run);
        // Close the current text segment so the next deltas render after the
        // tool lines instead of merging into the bubble above them.
        _persistAssistantSegment(run);
        _persistNewItems(run);
        final label = FoxyTexts.msg.assistant.agent.call(
          name: name,
          arguments: _compactArguments(arguments),
        );
        final line = run.texts.resolve(label);
        final message = AgentChatMessage(
          role: AgentChatRole.tool,
          text: line,
          label: label,
          toolCallId: callId,
        );
        run.pendingToolCalls[callId] = message;
        run.session.messages.add(message);
        unawaited(
          _sessionStore.appendMessage(
            run.session.id,
            AgentChatRole.tool,
            line,
            toolCallId: callId,
          ),
        );
        _publish(run.session);
      case AgentToolResultEvent(:final callId):
        final toolCall = run.pendingToolCalls.remove(callId);
        if (toolCall == null) return;
        toolCall.toolResult = (output: event.output, isError: event.isError);
        run.unsavedToolResults[callId] = event;
        _publish(run.session);
      case AgentCompletedEvent():
        _finishRun(run);
      case AgentFailedEvent(:final error):
        _failRun(run, error);
    }
  }

  bool _isCurrentRun(_AgentRun run) =>
      identical(_runs.value[run.session.id], run);

  Future<Map<String, String>> _loadContextSummary(
    AgentRecordContext context,
    int token,
  ) async {
    var summary = const <String, String>{};
    try {
      summary = await _recordSummaryLoader.execute(context);
    } catch (error) {
      LoggerUtil.instance.w('load agent record context summary failed: $error');
    }
    if (token == _summaryRequestToken &&
        identical(_attachedContexts[null], context)) {
      final updated = context.copyWith(
        summaryFields: summary,
        loadingSummary: false,
      );
      _attachedContexts[null] = updated;
      if (activeSessionId.value == null) {
        attachedContext.value = updated;
      }
    }
    return summary;
  }

  Future<void> _nameSession(
    AgentChatSession session,
    AgentProviderConfig provider,
    String message,
  ) async {
    try {
      final title = await _titleGenerator(provider, message);
      if (title == null ||
          _deleting.contains(session.id) ||
          !identical(_loaded[session.id], session)) {
        return;
      }
      session.title = title;
      sessions.value = [
        for (final meta in sessions.value)
          if (meta.id == session.id)
            AgentChatSessionMeta(
              id: meta.id,
              title: title,
              updatedAt: meta.updatedAt,
            )
          else
            meta,
      ];
      await _sessionStore.saveTitle(session.id, title);
    } catch (error) {
      LoggerUtil.instance.w('generate agent session title failed: $error');
    }
  }

  /// Persists the current assistant text segment (if any) and starts a new
  /// one on the next text event.
  void _persistAssistantSegment(_AgentRun run) {
    final assistant = run.assistant;
    if (assistant != null && assistant.text.isNotEmpty) {
      unawaited(
        _sessionStore.appendMessage(
          run.session.id,
          AgentChatRole.assistant,
          assistant.text,
        ),
      );
    }
    _clearEmptyAssistant(run);
  }

  /// Appends protocol items the agent loop added since the last flush, so a
  /// restart keeps the conversation state in sync with the transcript.
  void _persistNewItems(_AgentRun run) {
    final items = run.session.session.items;
    if (items.length <= run.persistedItemCount) return;
    final fresh = items.sublist(run.persistedItemCount);
    run.persistedItemCount = items.length;
    unawaited(
      Future.wait(
        fresh.map((item) {
          final result = item['type'] == 'function_call_output'
              ? run.unsavedToolResults.remove(item['call_id'])
              : null;
          return _sessionStore.appendItem(
            run.session.id,
            item,
            toolFailed: result?.isError ?? false,
          );
        }),
      ),
    );
  }

  void _persistReasoningSegment(_AgentRun run) {
    final reasoning = run.reasoning;
    final startedAt = run.reasoningStartedAt;
    run.reasoning = null;
    run.reasoningStartedAt = null;
    if (reasoning == null) return;
    if (reasoning.text.isEmpty) {
      run.session.messages.remove(reasoning);
      return;
    }
    if (startedAt != null) {
      final elapsedMs = _now().difference(startedAt).inMilliseconds;
      if (elapsedMs > 0) {
        reasoning.durationMs = elapsedMs;
      }
    }
    unawaited(
      _sessionStore.appendMessage(
        run.session.id,
        reasoning.role,
        reasoning.text,
        durationMs: reasoning.durationMs,
      ),
    );
  }

  void _publish(AgentChatSession session) {
    if (session.id != activeSessionId.value) return;
    messages.value = List.of(session.messages);
  }

  Future<void> _removeSession(String id) async {
    _loaded.remove(id);
    sessions.value = sessions.value.where((meta) => meta.id != id).toList();
    final wasActive = !isDisposed && id == activeSessionId.value;
    if (wasActive) startNewSession();
    _drafts.remove(id);
    _attachedContexts.remove(id);
    if (wasActive) {
      final next = sessions.value
          .where((meta) => !_deleting.contains(meta.id))
          .firstOrNull;
      if (next != null) await selectSession(next.id);
    }
  }

  void _touch(AgentChatSession session) {
    final meta = AgentChatSessionMeta(
      id: session.id,
      title: session.title,
      updatedAt: DateTime.now(),
    );
    final rest = sessions.value.where((item) => item.id != session.id);
    sessions.value = [meta, ...rest];
    _publish(session);
  }

  static AgentChatUseCase _createChat({
    required AgentProviderConfig provider,
    required TableCatalog catalog,
    required ReadOnlyDataSource dataSource,
  }) => AgentChatUseCase(
    provider: provider,
    catalog: catalog,
    dataSource: dataSource,
  );
}

/// Per-run transcript state: which assistant bubble is currently receiving
/// text, whether any text was rendered, and how many protocol items were
/// already flushed to disk.
final class _AgentRun {
  final AgentChatSession session;
  late final pendingToolCalls = <String, AgentChatMessage>{};
  late final unsavedToolResults = <String, AgentToolResultEvent>{};

  AgentChatUseCase? chat;
  StreamSubscription<AgentEvent>? subscription;

  /// The assistant bubble receiving streamed text; cleared after a tool call
  /// so the next text segment starts a new bubble after the tool lines.
  AgentChatMessage? assistant;

  AgentChatMessage? reasoning;

  DateTime? reasoningStartedAt;

  /// Whether any assistant answer text was rendered.
  var hasText = false;

  /// Number of `AgentSession.items` already persisted for this run.
  var persistedItemCount = 0;

  final FoxyTexts texts;

  _AgentRun(this.session, this.texts);
}
