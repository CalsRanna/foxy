import 'package:foxy/feature/game_data/loot/entity/creature_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/model/shared_loot_kind.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/game_object_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Shared global list ViewModel for the 4 shared loot tables
/// (`creature`, `pickpocketing`, `skinning`, `gameobject`).
class SharedLootGlobalListViewModel
    with FieldControllerMixin, QueryVersionMixin {
  final SharedLootKind kind;

  final _creatureRepo = GetIt.instance.get<CreatureLootTemplateRepository>();
  final _pickpocketRepo = GetIt.instance
      .get<PickpocketingLootTemplateRepository>();
  final _skinningRepo = GetIt.instance.get<SkinningLootTemplateRepository>();
  final _gameObjectRepo = GetIt.instance
      .get<GameObjectLootTemplateRepository>();

  final items = signal<List<SharedLootBriefRow>>(const []);
  final total = signal(0);
  final loading = signal(false);
  final submitting = signal(false);
  final refreshError = signal<String?>(null);

  @override
  final page = signal(1);

  late final filterEntryController = registerController(
    IntFilterFieldController(fallback: 0),
  );
  late final filterNameController = registerController(StringFieldController());

  int _refreshToken = 0;

  SharedLootGlobalListViewModel({required this.kind});

  Future<void> copy(SharedLootBriefRow row) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        submitting.value = true;
        try {
          switch (kind) {
            case SharedLootKind.creature:
              await _creatureRepo.copyCreatureLootTemplate(
                CreatureLootTemplateKey(
                  entry: row.entry,
                  item: row.item,
                  reference: row.reference,
                  groupId: row.groupId,
                ),
              );
            case SharedLootKind.pickpocketing:
              await _pickpocketRepo.copyPickpocketingLootTemplate(
                PickpocketingLootTemplateKey(entry: row.entry, item: row.item),
              );
            case SharedLootKind.skinning:
              await _skinningRepo.copySkinningLootTemplate(
                SkinningLootTemplateKey(entry: row.entry, item: row.item),
              );
            case SharedLootKind.gameObject:
              await _gameObjectRepo.copyGameObjectLootTemplate(
                GameObjectLootTemplateKey(entry: row.entry, item: row.item),
              );
          }
          _logActivity(ActivityActionType.copy, '${row.entry}:${row.item}');
          await _refresh();
        } finally {
          submitting.value = false;
        }
      });

  Future<void> destroy(SharedLootBriefRow row) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        submitting.value = true;
        try {
          switch (kind) {
            case SharedLootKind.creature:
              await _creatureRepo.destroyCreatureLootTemplate(
                CreatureLootTemplateKey(
                  entry: row.entry,
                  item: row.item,
                  reference: row.reference,
                  groupId: row.groupId,
                ),
              );
            case SharedLootKind.pickpocketing:
              await _pickpocketRepo.destroyPickpocketingLootTemplate(
                PickpocketingLootTemplateKey(entry: row.entry, item: row.item),
              );
            case SharedLootKind.skinning:
              await _skinningRepo.destroySkinningLootTemplate(
                SkinningLootTemplateKey(entry: row.entry, item: row.item),
              );
            case SharedLootKind.gameObject:
              await _gameObjectRepo.destroyGameObjectLootTemplate(
                GameObjectLootTemplateKey(entry: row.entry, item: row.item),
              );
          }
          _logActivity(ActivityActionType.delete, '${row.entry}:${row.item}');
          normalizePageAfterDelete(total.value - 1);
          await _refresh();
        } finally {
          submitting.value = false;
        }
      });

  void dispose() {
    _refreshToken++;
    disposeControllers();
  }

  Future<void> initSignals() => _refresh();

  Future<void> paginate(int nextPage) => _refresh(nextPage: nextPage);

  Future<void> reset() {
    filterEntryController.clear();
    filterNameController.init('');
    return search();
  }

  Future<void> search() => _refresh(nextPage: 1);

  void _logActivity(ActivityActionType action, String entityName) {
    try {
      EntityWrittenEvent.publish(
        GetIt.instance.get<EventBus>(),
        ActivityLogEntity(
          module: kind.module,
          actionType: action,
          entityName: entityName,
          createdAt: DateTime.now(),
        ),
      );
    } catch (_) {}
  }

  Future<void> _refresh({int? nextPage}) async {
    final token = ++_refreshToken;
    final currentPage = nextPage ?? page.value;
    loading.value = true;
    refreshError.value = null;
    try {
      final entry = filterEntryController.collectOptional() ?? 0;
      final name = filterNameController.collect().trim();
      final int count;
      final List<SharedLootBriefRow> rows;
      switch (kind) {
        case SharedLootKind.creature:
          final filter = CreatureLootTemplateFilter(entry: entry, name: name);
          count = await _creatureRepo.countLootTemplateRows(filter: filter);
          if (token != _refreshToken || isDisposed) return;
          final list = await _creatureRepo.getBriefLootTemplateRows(
            filter: filter,
            page: currentPage,
          );
          rows = list
              .map(
                (e) => SharedLootBriefRow(
                  entry: e.entry,
                  item: e.item,
                  reference: e.reference,
                  chance: e.chance,
                  questRequired: e.questRequired,
                  groupId: e.groupId,
                  minCount: e.minCount,
                  maxCount: e.maxCount,
                  displayName: e.displayName,
                  itemQuality: e.itemQuality,
                  itemIcon: e.itemIcon,
                ),
              )
              .toList();
        case SharedLootKind.pickpocketing:
          final filter = PickpocketingLootTemplateFilter(
            entry: entry,
            name: name,
          );
          count = await _pickpocketRepo.countLootTemplateRows(filter: filter);
          if (token != _refreshToken || isDisposed) return;
          final list = await _pickpocketRepo.getBriefLootTemplateRows(
            filter: filter,
            page: currentPage,
          );
          rows = list
              .map(
                (e) => SharedLootBriefRow(
                  entry: e.entry,
                  item: e.item,
                  reference: e.reference,
                  chance: e.chance,
                  questRequired: e.questRequired,
                  groupId: e.groupId,
                  minCount: e.minCount,
                  maxCount: e.maxCount,
                  displayName: e.displayName,
                  itemQuality: e.itemQuality,
                  itemIcon: e.itemIcon,
                ),
              )
              .toList();
        case SharedLootKind.skinning:
          final filter = SkinningLootTemplateFilter(entry: entry, name: name);
          count = await _skinningRepo.countLootTemplateRows(filter: filter);
          if (token != _refreshToken || isDisposed) return;
          final list = await _skinningRepo.getBriefLootTemplateRows(
            filter: filter,
            page: currentPage,
          );
          rows = list
              .map(
                (e) => SharedLootBriefRow(
                  entry: e.entry,
                  item: e.item,
                  reference: e.reference,
                  chance: e.chance,
                  questRequired: e.questRequired,
                  groupId: e.groupId,
                  minCount: e.minCount,
                  maxCount: e.maxCount,
                  displayName: e.displayName,
                  itemQuality: e.itemQuality,
                  itemIcon: e.itemIcon,
                ),
              )
              .toList();
        case SharedLootKind.gameObject:
          final filter = GameObjectLootTemplateFilter(entry: entry, name: name);
          count = await _gameObjectRepo.countLootTemplateRows(filter: filter);
          if (token != _refreshToken || isDisposed) return;
          final list = await _gameObjectRepo.getBriefLootTemplateRows(
            filter: filter,
            page: currentPage,
          );
          rows = list
              .map(
                (e) => SharedLootBriefRow(
                  entry: e.entry,
                  item: e.item,
                  reference: e.reference,
                  chance: e.chance,
                  questRequired: e.questRequired,
                  groupId: e.groupId,
                  minCount: e.minCount,
                  maxCount: e.maxCount,
                  displayName: e.displayName,
                  itemQuality: e.itemQuality,
                  itemIcon: e.itemIcon,
                ),
              )
              .toList();
      }
      if (token != _refreshToken || isDisposed) return;
      if (nextPage != null) {
        page.value = nextPage;
        markQueryVersion();
      }
      total.value = count;
      items.value = rows;
    } catch (error) {
      if (token != _refreshToken || isDisposed) return;
      refreshError.value = FoxyExceptions.message(error);
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }
}
