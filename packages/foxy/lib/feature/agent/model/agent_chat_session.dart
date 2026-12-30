import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// One message rendered in the agent workspace.
class AgentChatMessage {
  final AgentChatRole role;
  final String? toolCallId;

  /// Live app messages follow the active edition. Session files retain their
  /// original rendered text, like the rest of the transcript.
  final FoxyMessage? _label;

  /// Mutable so streamed deltas can be appended without rebuilding objects.
  String text;

  /// Elapsed milliseconds for a completed reasoning segment, if recorded.
  int? durationMs;

  /// Optional label of the detail-page record context attached to a user turn.
  final String? contextLabel;

  /// Set on the original tool row when the result arrives.
  ({String output, bool isError})? toolResult;

  AgentChatMessage({
    required this.role,
    required this.text,
    this.toolCallId,
    this._label,
    this.durationMs,
    this.contextLabel,
    this.toolResult,
  });

  factory AgentChatMessage.fromJson(Map<String, Object?> json) {
    final roleName = json['role'];
    final text = json['text'];
    final rawDuration = json['durationMs'];
    final rawContextLabel = json['contextLabel'];
    final rawOutput = json['toolOutput'];
    return AgentChatMessage(
      role: AgentChatRole.values.firstWhere(
        (role) => role.name == roleName,
        orElse: () => AgentChatRole.tool,
      ),
      text: text is String ? text : '',
      toolCallId: switch (json['toolCallId']) {
        final String id => id,
        _ => null,
      },
      durationMs: rawDuration is int && rawDuration >= 0 ? rawDuration : null,
      contextLabel: rawContextLabel is String && rawContextLabel.isNotEmpty
          ? rawContextLabel
          : null,
      toolResult: rawOutput is String
          ? (output: rawOutput, isError: json['toolFailed'] == true)
          : null,
    );
  }

  bool get toolFailed => toolResult?.isError ?? false;

  String displayText(FoxyTexts texts) =>
      _label == null ? text : texts.resolve(_label);

  Map<String, Object?> toJson() => {
    'role': role.name,
    'text': text,
    'toolCallId': ?toolCallId,
    'durationMs': ?durationMs,
    'contextLabel': ?contextLabel,
    'toolOutput': ?toolResult?.output,
    if (toolFailed) 'toolFailed': true,
  };
}

/// Who produced a chat message.
enum AgentChatRole { user, assistant, tool, reasoning, error }

/// One conversation in the agent session list.
class AgentChatSession {
  final String id;

  /// The model-generated title or a short excerpt of the first message.
  String title;

  /// Protocol-level conversation state sent with every request.
  final session = AgentSession();

  final messages = <AgentChatMessage>[];

  AgentChatSession({required this.id, required this.title});

  /// Session title derived from the first user message.
  static String titleFrom(String text) {
    return text.split('\n').first.trim();
  }
}

/// Lightweight session entry shown in the session list.
class AgentChatSessionMeta {
  final String id;

  final String title;

  final DateTime updatedAt;

  const AgentChatSessionMeta({
    required this.id,
    required this.title,
    required this.updatedAt,
  });

  /// Returns the persisted title or the localized default for unnamed chats.
  String displayTitle(FoxyTexts texts) => title.isEmpty
      ? texts.resolve(FoxyConstMessages.metadataAgentViewModelNewSession)
      : title;
}
