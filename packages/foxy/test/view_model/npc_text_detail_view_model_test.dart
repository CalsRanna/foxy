import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/entity/npc_text_entity.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/repository/npc_text_repository.dart';
import 'package:foxy/view_model/npc_text_detail_view_model.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NpcTextDetailViewModel', () {
    late _MemoryNpcTextRepository repository;
    late NpcTextDetailViewModel viewModel;

    setUp(() {
      repository = _MemoryNpcTextRepository();
      final eventBus = EventBus();
      addTearDown(eventBus.destroy);
      GetIt.instance
        ..registerSingleton<EventBus>(eventBus)
        ..registerSingleton<NpcTextRepository>(repository);
      viewModel = NpcTextDetailViewModel();
      addTearDown(viewModel.dispose);
    });

    tearDown(() => GetIt.instance.reset());

    test('Editing text and emotes in different slots saves them to the original record', () async {
      const original = NpcTextEntity(
        id: 10,
        text00: 'Greeting',
        text01: 'Alternate greeting',
        probability0: 0.75,
        em05: 12,
        text70: 'Farewell',
        text71: 'Alternate farewell',
        broadcastTextId7: 42,
        probability7: 0.25,
        em75: 45,
        verifiedBuild: 12340,
      );
      repository.rows[10] = original;

      await viewModel.initSignals(key: 10);

      expect(viewModel.text00Controller.collect(), original.text00);
      expect(viewModel.text01Controller.collect(), original.text01);
      expect(viewModel.text70Controller.collect(), original.text70);
      expect(viewModel.text71Controller.collect(), original.text71);
      expect(viewModel.em05Controller.collect(), original.em05);
      expect(viewModel.em75Controller.collect(), original.em75);

      viewModel.text01Controller.init('Updated greeting');
      viewModel.em75Controller.init(46);
      await viewModel.persist();

      final saved = original.copyWith(text01: 'Updated greeting', em75: 46);
      expect(repository.updatedKeys, [10]);
      expect(repository.rows.values.single, saved);
      expect(viewModel.entity.value, saved);
      expect(viewModel.persistedKey.value, 10);
    });

    test('Creating a new record generates an ID and stores it', () async {
      await viewModel.initSignals();

      expect(viewModel.idController.collect(), 100);
      expect(viewModel.persistedKey.value, isNull);
      expect(repository.rows, isEmpty);

      viewModel.text00Controller.init('New greeting');
      await viewModel.persist();

      const saved = NpcTextEntity(id: 100, text00: 'New greeting');
      expect(repository.storedKeys, [100]);
      expect(repository.rows.values.single, saved);
      expect(viewModel.persistedKey.value, 100);
    });
  });
}

class _MemoryNpcTextRepository extends NpcTextRepository {
  final rows = <int, NpcTextEntity>{};
  final storedKeys = <int>[];
  final updatedKeys = <int>[];

  @override
  Future<NpcTextEntity> createNpcText([int? id]) async =>
      NpcTextEntity(id: id ?? 100);

  @override
  Future<NpcTextEntity?> getNpcText(int key) async => rows[key];

  @override
  Future<int> storeNpcText(NpcTextEntity npcText) async {
    storedKeys.add(npcText.id);
    rows[npcText.id] = npcText;
    return npcText.id;
  }

  @override
  Future<void> updateNpcText(int originalKey, NpcTextEntity npcText) async {
    updatedKeys.add(originalKey);
    rows[originalKey] = npcText;
  }
}
