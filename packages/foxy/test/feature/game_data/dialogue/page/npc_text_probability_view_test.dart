import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/dialogue/entity/npc_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/page/npc_text/npc_text_view.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/save_npc_text_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/npc_text_detail_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeNpcTextRepository repository;

  setUp(() {
    repository = _FakeNpcTextRepository();
    final localeRepo = NpcTextLocaleRepository();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(FoxyStateViewModel())
      ..registerSingleton<NpcTextRepository>(repository)
      ..registerSingleton<NpcTextLocaleRepository>(localeRepo)
      ..registerSingleton(
        SaveNpcTextUseCase(
          transaction: _PassthroughTransaction(),
          npcTextRepository: repository,
          localeRepository: localeRepo,
          activityLogService: ActivityLogService(ActivityLogRepository(), bus),
        ),
      );
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'NpcTextView labels Probability0..7 without percent sign and round-trips 0.75 and 0.25 without scaling',
    (tester) async {
      tester.view.physicalSize = const Size(1440, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final vm = NpcTextDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 779);

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: NpcTextView(viewModel: vm)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('几率'), findsNWidgets(8));
      expect(find.text('几率(%)'), findsNothing);

      final prob0Finder = _doubleInput('Probability0');
      final prob1Finder = _doubleInput('Probability1');
      expect(
        tester
            .widget<FoxyNumberInput<double>>(prob0Finder)
            .controller
            .controller
            .text,
        '0.75',
      );
      expect(
        tester
            .widget<FoxyNumberInput<double>>(prob1Finder)
            .controller
            .controller
            .text,
        '0.25',
      );

      // Save loaded values directly without scaling.
      await vm.persist();
      expect(repository.saved?.probability0, 0.75);
      expect(repository.saved?.probability1, 0.25);

      // Edit fields with 0.25 and 0.75 and verify saving keeps raw values.
      await tester.ensureVisible(prob0Finder);
      await tester.enterText(
        find.descendant(of: prob0Finder, matching: find.byType(EditableText)),
        '0.25',
      );
      await tester.ensureVisible(prob1Finder);
      await tester.enterText(
        find.descendant(of: prob1Finder, matching: find.byType(EditableText)),
        '0.75',
      );
      await tester.pumpAndSettle();

      await vm.persist();
      expect(repository.saved?.probability0, 0.25);
      expect(repository.saved?.probability1, 0.75);
    },
  );
}

Finder _doubleInput(String placeholder) => find.byWidgetPredicate(
  (w) => w is FoxyNumberInput<double> && w.placeholder == placeholder,
);

class _FakeNpcTextRepository extends NpcTextRepository {
  NpcTextEntity? saved;

  @override
  Future<NpcTextEntity?> getNpcText(int key) async =>
      NpcTextEntity(id: key, probability0: 0.75, probability1: 0.25);

  @override
  Future<void> updateNpcText(int originalKey, NpcTextEntity entity) async {
    saved = entity;
  }
}

final class _PassthroughTransaction extends DatabaseTransaction {
  @override
  Future<T> execute<T>(Future<T> Function() action) => action();
}
