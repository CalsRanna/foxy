import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_template_entity.dart';
import 'package:foxy/feature/game_data/world/page/dbc_faction_template/dbc_faction_template_detail_page.dart';
import 'package:foxy/feature/game_data/world/repository/dbc_faction_template_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/dbc_faction_template_detail_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    GetIt.instance.registerSingleton(FoxyStateViewModel());
    GetIt.instance.registerSingleton<EventBus>(EventBus(sync: true));
    GetIt.instance.registerSingleton<RouterFacade>(RouterFacade());
    GetIt.instance.registerFactory(() => DbcFactionTemplateDetailViewModel());
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'Disposing DbcFactionTemplateDetailPage before initSignals completes skips touching disposed factionController',
    (tester) async {
      final completer = Completer<DbcFactionTemplateEntity>();
      GetIt.instance.registerSingleton<DbcFactionTemplateRepository>(
        _PendingDbcFactionTemplateRepository(completer.future),
      );

      tester.view.physicalSize = const Size(1600, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          home: const Scaffold(
            body: DbcFactionTemplateDetailPage(initialFaction: 77),
          ),
        ),
      );
      await tester.pump();

      // Dispose the page while createDbcFactionTemplate is still pending.
      await tester.pumpWidget(const SizedBox());
      await tester.pump();

      completer.complete(const DbcFactionTemplateEntity(id: 500));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    },
  );
}

class _PendingDbcFactionTemplateRepository
    extends DbcFactionTemplateRepository {
  final Future<DbcFactionTemplateEntity> _pending;

  _PendingDbcFactionTemplateRepository(this._pending);

  @override
  Future<DbcFactionTemplateEntity> createDbcFactionTemplate() => _pending;
}
