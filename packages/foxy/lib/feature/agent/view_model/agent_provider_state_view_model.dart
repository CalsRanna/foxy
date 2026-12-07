import 'package:foxy/feature/agent/use_case/agent_provider_config_use_case.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Shared reactive state for the configured AI agent provider, synced between
/// the settings page and the agent chat view.
class AgentProviderStateViewModel {
  final AgentProviderConfigUseCase _useCase;

  final provider = signal<AgentProviderConfig?>(null);

  AgentProviderStateViewModel({AgentProviderConfigUseCase? useCase})
    : _useCase = useCase ?? GetIt.instance.get<AgentProviderConfigUseCase>();

  Future<AgentProviderConfig?> load() async {
    final previous = provider.peek();
    final loaded = await _useCase.load();
    final current = provider.peek();
    // Do not overwrite a newer provider saved while the disk read was in flight.
    if (!identical(previous, current)) return current;
    provider.value = loaded;
    return loaded;
  }

  Future<void> save(AgentProviderConfig config) async {
    await _useCase.save(config);
    provider.value = config;
  }
}
