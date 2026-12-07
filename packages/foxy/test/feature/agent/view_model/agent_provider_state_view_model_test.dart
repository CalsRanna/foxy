import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/agent/use_case/agent_provider_config_use_case.dart';
import 'package:foxy/feature/agent/view_model/agent_provider_state_view_model.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';

void main() {
  test(
    'save persists config and updates the reactive provider signal',
    () async {
      final config = _MemoryConfigUtil();
      final state = AgentProviderStateViewModel(
        useCase: AgentProviderConfigUseCase(config),
      );
      expect(state.provider.value, isNull);

      const provider = AgentProviderConfig(
        baseUrl: 'https://example.test/v1',
        apiKey: 'secret',
        model: 'gpt-test',
        requestReasoningSummary: true,
      );
      await state.save(provider);

      expect(state.provider.value, same(provider));
      expect(config.data['agent_base_url'], 'https://example.test/v1');
      expect(config.data['agent_model'], 'gpt-test');
      expect(config.data['agent_request_reasoning_summary'], isTrue);
    },
  );

  test(
    'an in-flight load does not overwrite a newer provider saved meanwhile',
    () async {
      final loadCompleter = Completer<Map<String, dynamic>>();
      final config = _MemoryConfigUtil(pendingLoad: loadCompleter);
      final state = AgentProviderStateViewModel(
        useCase: AgentProviderConfigUseCase(config),
      );

      final loadFuture = state.load();
      const saved = AgentProviderConfig(
        baseUrl: 'https://new.example/v1',
        apiKey: 'new-key',
        model: 'new-model',
      );
      await state.save(saved);

      loadCompleter.complete({
        'agent_base_url': 'https://old.example/v1',
        'agent_api_key': 'old-key',
        'agent_model': 'old-model',
      });
      final loaded = await loadFuture;

      expect(loaded, same(saved));
      expect(state.provider.value, same(saved));
    },
  );
}

final class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data = {};
  final Completer<Map<String, dynamic>>? pendingLoad;

  _MemoryConfigUtil({this.pendingLoad});

  @override
  Future<Map<String, dynamic>> load() async {
    final completer = pendingLoad;
    if (completer != null) return completer.future;
    return Map<String, dynamic>.of(data);
  }

  @override
  Future<void> update(Map<String, dynamic> patch) async {
    data.addAll(patch);
  }
}
