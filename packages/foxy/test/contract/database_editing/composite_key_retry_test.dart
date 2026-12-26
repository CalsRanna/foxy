import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_resistance_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/waypoint_data_point_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_resistance_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_text_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/waypoint_data_point_repository.dart';
import 'package:foxy/feature/game_data/creature/view_model/waypoint_data_point_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_repository.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_prerequisite_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_action_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_item_entity.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_prerequisite_repository.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_action_repository.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_item_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';

import 'recording_driver.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _Driver driver;
  late Laconic db;
  setUp(() {
    driver = _Driver();
    db = Laconic(driver);
  });
  test(
    'CreatureTemplateResistance rejects out-of-range school before writing',
    () async {
      final repo = _CreatureTemplateResistance(db);
      for (final value in [0, 7]) {
        final row = CreatureTemplateResistanceEntity(school: value);
        await expectLater(
          repo.storeCreatureTemplateResistance(row),
          throwsA(isA<ValidationException>()),
        );
        await expectLater(
          repo.updateCreatureTemplateResistance(
            CreatureTemplateResistanceKey.fromEntity(row),
            row,
          ),
          throwsA(isA<ValidationException>()),
        );
      }
      expect(driver.inserts, 0);
      expect(driver.whereKey, isNull);
    },
  );
  test(
    'PlayerCreateInfoAction rejects out-of-range button before writing',
    () async {
      final repo = _PlayerCreateInfoAction(db);
      for (final value in [-1, 144]) {
        final row = PlayerCreateInfoActionEntity(button: value);
        await expectLater(
          repo.storePlayerCreateInfoAction(row),
          throwsA(isA<ValidationException>()),
        );
        await expectLater(
          repo.updatePlayerCreateInfoAction(
            PlayerCreateInfoActionKey.fromEntity(row),
            row,
          ),
          throwsA(isA<ValidationException>()),
        );
      }
      expect(driver.inserts, 0);
      expect(driver.whereKey, isNull);
    },
  );
  test(
    'GossipMenuOption rejects out-of-range optionId before writing',
    () async {
      final repo = _GossipMenuOption(db);
      for (final value in [-1, 32]) {
        final row = GossipMenuOptionEntity(optionId: value);
        await expectLater(
          repo.storeGossipMenuOption(row),
          throwsA(isA<ValidationException>()),
        );
        await expectLater(
          repo.updateGossipMenuOption(GossipMenuOptionKey.fromEntity(row), row),
          throwsA(isA<ValidationException>()),
        );
      }
      expect(driver.inserts, 0);
      expect(driver.whereKey, isNull);
    },
  );
  test('CreatureText rejects out-of-range id before writing', () async {
    final repo = _CreatureText(db);
    for (final value in [-1, 256]) {
      final row = CreatureTextEntity(id: value);
      await expectLater(
        repo.storeCreatureText(row),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        repo.updateCreatureText(CreatureTextKey.fromEntity(row), row),
        throwsA(isA<ValidationException>()),
      );
    }
    expect(driver.inserts, 0);
    expect(driver.whereKey, isNull);
  });
  test('Bounded sequence retries fill gaps within a group', () async {
    driver.occupied = [0, 2, 255];
    final text = await _CreatureText(db).storeCreatureText(
      const CreatureTextEntity(creatureId: 12, groupId: 3, id: 255),
    );
    expect(text, const CreatureTextKey(creatureId: 12, groupId: 3, id: 1));
    driver.inserts = 0;
    driver.occupied = [0, 2, 31];
    final option = await _GossipMenuOption(db).storeGossipMenuOption(
      const GossipMenuOptionEntity(menuId: 12, optionId: 31),
    );
    expect(option, const GossipMenuOptionKey(menuId: 12, optionId: 1));
    driver.inserts = 0;
    driver.occupied = List.generate(32, (i) => i);
    await expectLater(
      _GossipMenuOption(db).storeGossipMenuOption(
        const GossipMenuOptionEntity(menuId: 12, optionId: 31),
      ),
      throwsA(isA<ValidationException>()),
    );
    expect(driver.inserts, 1);
  });
  test('A reassigned point is the identity used by the next save', () async {
    final bus = EventBus(sync: true);
    final events = <EntityWrittenEvent>[];
    bus.on<EntityWrittenEvent>().listen(events.add);
    GetIt.instance.registerSingleton(bus);
    GetIt.instance.registerSingleton<WaypointDataPointRepository>(_Points(db));
    final vm = WaypointDataPointDetailViewModel();
    addTearDown(() async {
      vm.dispose();
      bus.destroy();
      await GetIt.instance.reset();
    });
    await vm.createForPath(12);
    expect(vm.pointController.collect(), 6);
    await vm.saveWithSnapshot(vm.persist);
    expect(events.single.log.details!.rows.single.afterKey, {
      'id': 12,
      'point': 7,
    });
    expect(vm.persistedKey.value, const WaypointDataPointKey(id: 12, point: 7));
    expect(vm.pointController.collect(), 7);
    expect(vm.entity.value!.point, 7);
    expect(vm.hasUnsavedChanges, isFalse);
    vm.positionXController.init(99);
    await vm.persist();
    expect(driver.whereKey, [12, 7]);
  });
  test('Copy returns the actual point after a retry', () async {
    final key = await _Points(db)
        .copyWaypointDataPoint(const WaypointDataPointKey(id: 12, point: 1));
    expect(key, const WaypointDataPointKey(id: 12, point: 7));
  });
  test('An item chosen by the user cannot be renumbered on conflict', () async {
    await expectLater(
      _Items(db).storePlayerCreateInfoItem(
        const PlayerCreateInfoItemEntity(race: 1, class_: 2, itemId: 7),
      ),
      throwsA(isA<DuplicateKeyException>()),
    );
    expect(driver.inserts, 1);
  });
  test('A duplicate prerequisite cannot turn into a self-reference', () async {
    await expectLater(
      _Prerequisites(db).storeGameEventPrerequisite(
        const GameEventPrerequisiteEntity(eventEntry: 8, prerequisiteEvent: 7),
      ),
      throwsA(isA<DuplicateKeyException>()),
    );
    expect(driver.inserts, 1);
  });
}

class _CreatureTemplateResistance extends CreatureTemplateResistanceRepository {
  @override
  final Laconic laconic;
  _CreatureTemplateResistance(this.laconic);
}

class _CreatureText extends CreatureTextRepository {
  @override
  final Laconic laconic;
  _CreatureText(this.laconic);
}

class _Driver extends RecordingDriver {
  int inserts = 0;
  List<int> occupied = [];
  List<Object?>? whereKey;
  @override
  Future<int> affectingStatement(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    whereKey = params.sublist(params.length - 2);
    return 1;
  }

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    if (sql.contains('game_event_prerequisite')) {
      return [
        LaconicResult.fromMap({'max_id': 7}),
      ];
    }
    if (sql.toLowerCase().contains('max(')) {
      return [
        LaconicResult.fromMap({'max_id': inserts == 0 ? 5 : 6}),
      ];
    }
    return [
      for (final id in occupied)
        LaconicResult.fromMap({'ID': id, 'OptionID': id}),
    ];
  }

  @override
  Future<void> statement(String sql, [List<Object?> params = const []]) async {
    if (++inserts == 1) {
      throw LaconicException(
        'duplicate primary key',
        driver: 'mysql',
        code: '1062',
      );
    }
  }
}

class _GossipMenuOption extends GossipMenuOptionRepository {
  @override
  final Laconic laconic;
  _GossipMenuOption(this.laconic);
}

class _Items extends PlayerCreateInfoItemRepository {
  @override
  final Laconic laconic;
  _Items(this.laconic);
}

class _PlayerCreateInfoAction extends PlayerCreateInfoActionRepository {
  @override
  final Laconic laconic;
  _PlayerCreateInfoAction(this.laconic);
}

class _Points extends WaypointDataPointRepository {
  @override
  final Laconic laconic;
  _Points(this.laconic);
  @override
  Future<WaypointDataPointEntity> getWaypointDataPoint(
    WaypointDataPointKey key,
  ) async => WaypointDataPointEntity(id: key.id, point: key.point);
}

class _Prerequisites extends GameEventPrerequisiteRepository {
  @override
  final Laconic laconic;
  _Prerequisites(this.laconic);
}
