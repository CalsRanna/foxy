import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Maps errors emitted by `foxy_agent` to localized messages, falling back to
/// the shared core exception mapping for everything else.
abstract final class AgentErrorMessage {
  static final _errors = FoxyTexts.msg.errors;

  static FoxyMessage describe(Object error) => switch (error) {
    AgentHttpException(:final statusCode) => switch (statusCode) {
      401 || 403 => _errors.agentAuth,
      404 => _errors.agentEndpoint,
      429 => _errors.agentLimit,
      >= 500 => _errors.agentUnavailable(statusCode),
      _ => _errors.agentRequest(statusCode),
    },
    AgentException() => _errors.agentFailed,
    _ => FoxyExceptions.describe(error),
  };
}
