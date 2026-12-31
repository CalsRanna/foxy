import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/agent/model/agent_error_message.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  String zh(Object error) =>
      FoxyTexts.chinese.resolve(AgentErrorMessage.describe(error));

  test('maps AgentHttpException by status code', () {
    expect(
      zh(AgentHttpException(statusCode: 401, body: 'unauthorized')),
      'AI 模型鉴权失败，请检查 API Key 和权限配置',
    );
    expect(
      zh(AgentHttpException(statusCode: 404, body: 'not found')),
      'AI 模型接口或模型名称不存在，请检查服务商配置',
    );
    expect(
      zh(AgentHttpException(statusCode: 429, body: 'rate limit')),
      'AI 模型请求过于频繁或额度不足，请稍后重试',
    );
    expect(
      zh(AgentHttpException(statusCode: 503, body: 'unavailable')),
      'AI 模型服务暂时不可用（HTTP 503），请稍后重试',
    );
    expect(
      zh(AgentHttpException(statusCode: 400, body: 'bad request')),
      'AI 模型请求失败（HTTP 400），请检查配置后重试',
    );
  });

  test('maps AgentException to the assistant failure copy', () {
    expect(zh(const AgentException('stream ended')), 'AI 助手调用失败，请检查网络和模型配置后重试');
  });

  test('falls back to FoxyExceptions.describe for other errors', () {
    expect(zh(const DuplicateKeyException('test')), '相同主键的记录已存在');
  });

  test('AgentHttpException.toString preserves its subclass name', () {
    final error = AgentHttpException(statusCode: 500, body: 'boom');
    expect(error.toString(), startsWith('AgentHttpException: '));
  });
}
