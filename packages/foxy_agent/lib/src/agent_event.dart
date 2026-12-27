import 'package:foxy_agent/src/agent_exception.dart';

/// The run finished normally; the model answered without more tool calls.
final class AgentCompletedEvent extends AgentEvent {
  const AgentCompletedEvent();
}

/// Events emitted by the agent while a run is in progress.
sealed class AgentEvent {
  const AgentEvent();
}

/// The run failed; the event stream closes after this event.
final class AgentFailedEvent extends AgentEvent {
  /// Hosts map the error type to user-facing text before saving the turn.
  final AgentException error;

  const AgentFailedEvent(this.error);

  /// Diagnostic text for callers that only need the failure description.
  String get message => error.message;
}

/// A streamed chunk of reasoning text or summary returned by the provider.
final class AgentReasoningDeltaEvent extends AgentEvent {
  final String text;

  const AgentReasoningDeltaEvent(this.text);
}

/// A reasoning item finished, optionally with text that was not streamed.
final class AgentReasoningDoneEvent extends AgentEvent {
  final String text;

  const AgentReasoningDoneEvent([this.text = '']);
}

/// The provider started a reasoning output item.
final class AgentReasoningStartedEvent extends AgentEvent {
  const AgentReasoningStartedEvent();
}

/// A streamed chunk of the model's visible output text.
final class AgentTextDeltaEvent extends AgentEvent {
  final String text;

  const AgentTextDeltaEvent(this.text);
}

/// The model requested a tool call.
final class AgentToolCallEvent extends AgentEvent {
  final String callId;

  final String name;

  final Map<String, Object?> arguments;

  const AgentToolCallEvent({
    required this.callId,
    required this.name,
    required this.arguments,
  });
}

/// The result of a tool call, already scheduled to be sent back to the model.
final class AgentToolResultEvent extends AgentEvent {
  final String callId;

  final String name;

  /// The output string sent to the model (JSON-encoded unless the tool
  /// returned a plain string).
  final String output;

  final bool isError;

  const AgentToolResultEvent({
    required this.callId,
    required this.name,
    required this.output,
    required this.isError,
  });
}
