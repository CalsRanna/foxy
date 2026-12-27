@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/di/di.dart';
import 'package:foxy/feature/shell/view_model/bootstrap_workflow_view_model.dart';
import 'package:foxy/feature/shell/view_model/database_session_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

import 'integration_mysql.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Switching databases repopulates session state and keeps preferences',
    () async {
      final getIt = GetIt.instance;
      addTearDown(() => getIt.reset());
      addTearDown(() => Database.instance.close());
      await connectIntegrationWorldDatabase(const []);
      await Database.instance.close();

      DI.ensureInitialized();
      getIt.pushNewScope();
      getIt.registerSingleton<ConfigUtil>(_MemoryConfigUtil());
      final session = getIt.get<DatabaseSessionViewModel>();
      final state = getIt.get<FoxyStateViewModel>()..setSidebarExpanded(true);
      final features = getIt.get<FeatureStateViewModel>();
      final locale = getIt.get<LocaleQuerySettings>();

      for (final config in [
        integrationMysqlConfig(),
        integrationWorldMysqlConfig(),
      ]) {
        final workflow = getIt.get<BootstrapWorkflowViewModel>();
        addTearDown(workflow.dispose);
        workflow.hostController.init(config.host);
        workflow.portController.init(config.port.toString());
        workflow.databaseController.init(config.database);
        workflow.usernameController.init(config.username);
        workflow.passwordController.init(config.password);
        await workflow.start();

        expect(workflow.status.value, WorkflowStatus.succeeded);
        expect(session.config?.database, config.database);
        expect(state.initialized.value, isTrue);
        expect(locale.localeEnabled, workflow.result.value!.localeEnabled);
        expect(features.allFeatures.value, isNotEmpty);

        expect(await session.disconnect(), isTrue);
        expect(session.config, isNull);
        expect(state.initialized.value, isFalse);
        expect(locale.localeEnabled, isTrue);
        expect(features.allFeatures.value, isEmpty);
        expect(state.sidebarExpanded.value, isTrue);
      }
    },
  );
}

class _MemoryConfigUtil extends ConfigUtil {
  @override
  Future<Map<String, dynamic>> load() async => {'locale_enabled': false};

  @override
  Future<void> update(Map<String, dynamic> values) async {}
}
