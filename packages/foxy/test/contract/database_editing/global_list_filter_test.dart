import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_locale_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_repository.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/copy_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/destroy_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_global_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/model/shared_loot_kind.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/game_object_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/shared_loot_global_list_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';

import 'recording_driver.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final queries = <LaconicQuery>[];
  late Laconic db;
  setUp(() {
    queries.clear();
    db = Laconic(_ListDriver(), listen: queries.add);
    GetIt.instance.registerSingleton(
      LocaleQuerySettings()..update(localeEnabled: false),
    );
  });
  tearDown(() => GetIt.instance.reset());

  void expectQuery(String table, List<Object?> filters, {int offset = 0}) {
    expect(queries, hasLength(2));
    expect(queries.first.sql, contains(table));
    expect(queries.last.sql, contains(table));
    expect(queries.first.bindings, filters);
    expect(queries.last.bindings, [...filters, 50, offset]);
    queries.clear();
  }

  for (final kind in SharedLootKind.values) {
    test(
      '${kind.name} validates Entry before searching or turning pages',
      () async {
        GetIt.instance
          ..registerSingleton<CreatureLootTemplateRepository>(_CreatureRepo(db))
          ..registerSingleton<GameObjectLootTemplateRepository>(_ObjectRepo(db))
          ..registerSingleton<PickpocketingLootTemplateRepository>(
            _PickpocketRepo(db),
          )
          ..registerSingleton<SkinningLootTemplateRepository>(
            _SkinningRepo(db),
          );
        final vm = SharedLootGlobalListViewModel(kind: kind);
        addTearDown(vm.dispose);
        final entry = vm.filterEntryController.controller;
        entry.text = '  ';
        await vm.initSignals();
        expectQuery(kind.module, []);

        vm.filterNameController.init('  sword  ');
        entry.text = '0';
        await vm.search();
        expectQuery(kind.module, [0, '%sword%']);
        entry.text = ' 42 ';
        await vm.paginate(2);
        expectQuery(kind.module, [42, 0, '%sword%'], offset: 50);
        expect(vm.items.value.single.entry, 42);
        final version = vm.queryVersion.value;
        final rows = vm.items.value;
        entry.text = '42x';
        await vm.search();
        expect(vm.refreshError.value, isNotEmpty);
        await vm.paginate(1);
        expect(queries, isEmpty);
        expect(vm.refreshError.value, isNotEmpty);
        expect(vm.loading.value, isFalse);
        expect(vm.items.value, same(rows));
        expect(vm.total.value, 51);
        expect(vm.page.value, 2);
        expect(vm.queryVersion.value, version);

        entry.text = '7';
        await vm.search();
        expect(vm.refreshError.value, isNull);
        expect(vm.page.value, 1);
        expectQuery(kind.module, [7, 0, '%sword%']);
        entry.text = '-';
        await vm.reset();
        expect(entry.text, isEmpty);
        expect(vm.filterNameController.collect(), isEmpty);
        expectQuery(kind.module, []);
        expect(vm.filterEntryController, isA<IntFilterFieldController>());

        final pending = vm.search();
        entry.text = 'abc';
        await vm.search();
        await pending;
        expect(queries, hasLength(1));
        expect(vm.refreshError.value, isNotEmpty);
        expect(vm.loading.value, isFalse);
      },
    );
  }

  group('Global menu options', () {
    const table = 'gossip_menu_option';
    late GossipMenuOptionGlobalListViewModel vm;
    setUp(() {
      final repo = _MenuRepo(db);
      final locales = GossipMenuOptionLocaleRepository();
      final service = ActivityLogService(ActivityLogRepository());
      GetIt.instance
        ..registerSingleton<GossipMenuOptionRepository>(repo)
        ..registerSingleton(
          CopyGossipMenuOptionUseCase(
            transaction: DatabaseTransaction(db),
            optionRepository: repo,
            localeRepository: locales,
            activityLogService: service,
          ),
        )
        ..registerSingleton(
          DestroyGossipMenuOptionUseCase(
            transaction: DatabaseTransaction(db),
            optionRepository: repo,
            localeRepository: locales,
            activityLogService: service,
          ),
        );
      vm = GossipMenuOptionGlobalListViewModel();
      addTearDown(vm.dispose);
    });

    test('A new invalid draft supersedes a pending count', () async {
      final pending = vm.search();
      vm.filterActionMenuIdController.controller.text = '-';
      await vm.search();
      await pending;
      expect(queries, hasLength(1));
      expect(vm.total.value, 0);
      expect(vm.items.value, isEmpty);
      expect(vm.refreshError.value, isNotEmpty);
      expect(vm.loading.value, isFalse);
    });

    test('Blank IDs omit predicates, explicit zeros and signed targets match exactly', () async {
      vm.filterMenuIdController.controller.text = '  ';
      vm.filterActionMenuIdController.controller.text = '0';
      await vm.search();
      expect(queries.first.sql, contains('ActionMenuID'));
      expectQuery(table, [0]);
      vm.filterMenuIdController.controller.text = '0';
      vm.filterActionMenuIdController.controller.text = '  ';
      await vm.search();
      expect(queries.first.sql, isNot(contains('ActionMenuID')));
      expectQuery(table, [0]);
      vm.filterOptionTextController.init('  hello  ');
      vm.filterMenuIdController.controller.text = ' 15 ';
      vm.filterActionMenuIdController.controller.text = '-1';
      await vm.paginate(2);
      expectQuery(table, [15, -1, '%hello%'], offset: 50);
      expect(vm.filterMenuIdController, isA<IntFilterFieldController>());
      expect(vm.filterActionMenuIdController, isA<IntFilterFieldController>());
    });

    test(
      'Either invalid ID blocks both queries and permits correction or reset',
      () async {
        await vm.paginate(2);
        expectQuery(table, [], offset: 50);
        final version = vm.queryVersion.value;
        vm.filterMenuIdController.controller.text = 'abc';
        await vm.search();
        expect(queries, isEmpty);
        expect(vm.refreshError.value, isNotEmpty);
        vm.filterMenuIdController.controller.text = '0';
        vm.filterActionMenuIdController.controller.text = '1.5';
        await vm.paginate(1);
        expect(queries, isEmpty);
        expect(vm.refreshError.value, isNotEmpty);
        expect(vm.loading.value, isFalse);
        expect(vm.total.value, 51);
        expect(vm.page.value, 2);
        expect(vm.queryVersion.value, version);

        vm.filterActionMenuIdController.controller.text = '0';
        await vm.search();
        expect(vm.refreshError.value, isNull);
        expect(vm.page.value, 1);
        expectQuery(table, [0, 0]);

        vm.filterOptionTextController.init('hi');
        vm.filterActionMenuIdController.controller.text = 'x';
        await vm.search();
        expect(queries, isEmpty);
        await vm.reset();
        expect(vm.refreshError.value, isNull);
        expect(vm.filterMenuIdController.controller.text, isEmpty);
        expect(vm.filterActionMenuIdController.controller.text, isEmpty);
        expect(vm.filterOptionTextController.collect(), isEmpty);
        expectQuery(table, []);
      },
    );
  });
}

class _CreatureRepo extends CreatureLootTemplateRepository {
  @override
  final Laconic laconic;
  _CreatureRepo(this.laconic);
}

class _ListDriver extends RecordingDriver {
  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async => [
    LaconicResult.fromMap(
      sql.toLowerCase().contains('count(')
          ? {'aggregate': 51}
          : {'Entry': 42, 'MenuID': 15},
    ),
  ];
}

class _MenuRepo extends GossipMenuOptionRepository {
  @override
  final Laconic laconic;
  _MenuRepo(this.laconic);
}

class _ObjectRepo extends GameObjectLootTemplateRepository {
  @override
  final Laconic laconic;
  _ObjectRepo(this.laconic);
}

class _PickpocketRepo extends PickpocketingLootTemplateRepository {
  @override
  final Laconic laconic;
  _PickpocketRepo(this.laconic);
}

class _SkinningRepo extends SkinningLootTemplateRepository {
  @override
  final Laconic laconic;
  _SkinningRepo(this.laconic);
}
