import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_proc_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_proc_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_proc_linked_detail_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MemorySpellProcRepository repository;
  late SpellProcLinkedDetailViewModel viewModel;

  setUp(() {
    repository = _MemorySpellProcRepository();
    final eventBus = EventBus();
    addTearDown(eventBus.destroy);
    GetIt.instance
      ..registerSingleton<EventBus>(eventBus)
      ..registerSingleton<SpellProcRepository>(repository);
    viewModel = SpellProcLinkedDetailViewModel();
    addTearDown(viewModel.dispose);
  });

  tearDown(() => GetIt.instance.reset());

  test(
    'Concurrent creation reports the collision and loads the stored row',
    () async {
      await viewModel.initSignals(linkKey: 300);
      repository.rows[300] = const SpellProcEntity(spellId: 300, chance: 25);
      viewModel.chanceController.init(50);

      await expectLater(
        viewModel.persist(),
        throwsA(isA<DuplicateKeyException>()),
      );
      expect(viewModel.editingKey.value, 300);
      expect(viewModel.chanceController.collect(), 25.0);
      expect(repository.storedKeys, isEmpty);
      expect(repository.updatedKeys, isEmpty);
    },
  );

  test('Loading a negative SpellId proc keeps editingKey negative for update and delete', () async {
    repository.rows[-66799] = const SpellProcEntity(
      spellId: -66799,
      chance: 25,
    );

    await viewModel.initSignals(linkKey: 66799);

    expect(viewModel.editingKey.value, -66799);
    expect(viewModel.spellIdController.collect(), -66799);
    expect(viewModel.chanceController.collect(), 25.0);

    viewModel.chanceController.init(50);
    await viewModel.persist();

    expect(repository.updatedKeys, [-66799]);
    expect(repository.rows[-66799]?.chance, 50.0);
    expect(viewModel.editingKey.value, -66799);

    await repository.destroySpellProc(viewModel.editingKey.value!);

    expect(repository.destroyedKeys, [-66799]);
    expect(repository.rows.containsKey(-66799), isFalse);
    await viewModel.setLinkKey(12345);
    expect(viewModel.editingKey.value, isNull);
  });

  test(
    'Creating a new proc with a negative SpellId stores and reloads it cleanly',
    () async {
      await viewModel.initSignals(linkKey: 12345);

      expect(viewModel.editingKey.value, isNull);
      expect(viewModel.spellIdController.collect(), 12345);

      viewModel.spellIdController.init(-12345);
      viewModel.chanceController.init(15);
      await viewModel.persist();

      expect(repository.storedKeys, [-12345]);
      expect(viewModel.editingKey.value, -12345);
      expect(viewModel.spellIdController.collect(), -12345);
    },
  );
}

class _MemorySpellProcRepository extends SpellProcRepository {
  final rows = <int, SpellProcEntity>{};
  final storedKeys = <int>[];
  final updatedKeys = <int>[];
  final destroyedKeys = <int>[];

  @override
  Future<SpellProcEntity> createSpellProc([int? spellId]) async {
    return SpellProcEntity(spellId: spellId ?? 1);
  }

  @override
  Future<void> destroySpellProc(int key) async {
    rows.remove(key);
    destroyedKeys.add(key);
  }

  @override
  Future<SpellProcEntity?> getSpellProc(int key) async {
    return rows[key] ?? rows[-key];
  }

  @override
  Future<int> storeSpellProc(SpellProcEntity spellProc) async {
    if (rows.containsKey(spellProc.spellId)) {
      throw const DuplicateKeyException('duplicate spell proc');
    }
    rows[spellProc.spellId] = spellProc;
    storedKeys.add(spellProc.spellId);
    return spellProc.spellId;
  }

  @override
  Future<void> updateSpellProc(
    int originalKey,
    SpellProcEntity spellProc,
  ) async {
    rows.remove(originalKey);
    rows[spellProc.spellId] = spellProc;
    updatedKeys.add(originalKey);
  }
}
