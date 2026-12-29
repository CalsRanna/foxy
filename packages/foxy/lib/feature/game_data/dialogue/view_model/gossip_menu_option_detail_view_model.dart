import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_repository.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/save_gossip_menu_option_use_case.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Detail ViewModel for standalone `gossip_menu_option` records.
class GossipMenuOptionDetailViewModel with FieldControllerMixin {
  final _repository = GetIt.instance.get<GossipMenuOptionRepository>();
  final _saveUseCase = GetIt.instance.get<SaveGossipMenuOptionUseCase>();

  final entity = signal<GossipMenuOptionEntity?>(null);
  final persistedKey = signal<GossipMenuOptionKey?>(null);
  final loading = signal(false);
  final submitting = signal(false);
  final errorMessage = signal<FoxyMessage?>(null);

  late final menuIdController = registerController(IntFieldController());
  late final optionIdController = registerController(IntFieldController());
  late final optionIconController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final optionTextController = registerController(StringFieldController());
  late final optionBroadcastTextIdController = registerController(
    IntFieldController(),
  );
  late final optionTypeController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final optionNpcFlagController = registerController(
    FlagFieldController(),
  );
  late final actionMenuIdController = registerController(IntFieldController());
  late final actionPoiIdController = registerController(IntFieldController());
  late final boxCodedController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final boxMoneyController = registerController(IntFieldController());
  late final boxTextController = registerController(StringFieldController());
  late final boxBroadcastTextIdController = registerController(
    IntFieldController(),
  );
  late final verifiedBuildController = registerController(IntFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  void dispose() => disposeControllers();

  Future<void> initSignals({GossipMenuOptionKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        const blank = GossipMenuOptionEntity();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final record = await _repository.getGossipMenuOption(key);
      if (record == null) {
        throw RecordNotFoundException('record not found');
      }
      if (isDisposed) return;
      entity.value = record;
      _applyCandidate(record);
      persistedKey.value = key;
    } catch (error, stackTrace) {
      entity.value = null;
      errorMessage.value = FoxyExceptions.describe(error);
      LoggerUtil.instance.e(
        'Failed to load gossip_menu_option detail',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } finally {
      if (!isDisposed) loading.value = false;
    }
  }

  Future<void> persist() async {
    if (!canSave) throw RecordNotFoundException('detail not loaded');
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      final candidate = _collectCandidate();
      final storedKey = await _saveUseCase.execute(
        originalKey: persistedKey.value,
        candidate: candidate,
      );
      persistedKey.value = storedKey;
      if (storedKey.optionId != candidate.optionId) {
        applyStoredKey(optionIdController, storedKey.optionId);
      }
      entity.value = candidate.copyWith(optionId: storedKey.optionId);
    } catch (error) {
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      if (!isDisposed) submitting.value = false;
    }
  }

  void _applyCandidate(GossipMenuOptionEntity candidate) {
    menuIdController.init(candidate.menuId);
    optionIdController.init(candidate.optionId);
    optionIconController.init(candidate.optionIcon);
    optionTextController.init(candidate.optionText);
    optionBroadcastTextIdController.init(candidate.optionBroadcastTextId);
    optionTypeController.init(candidate.optionType);
    optionNpcFlagController.init(candidate.optionNpcFlag);
    actionMenuIdController.init(candidate.actionMenuId);
    actionPoiIdController.init(candidate.actionPoiId);
    boxCodedController.init(candidate.boxCoded);
    boxMoneyController.init(candidate.boxMoney);
    boxTextController.init(candidate.boxText);
    boxBroadcastTextIdController.init(candidate.boxBroadcastTextId);
    verifiedBuildController.init(candidate.verifiedBuild);
  }

  GossipMenuOptionEntity _collectCandidate() {
    return GossipMenuOptionEntity(
      menuId: menuIdController.collect(),
      optionId: optionIdController.collect(),
      optionIcon: optionIconController.collect(),
      optionText: optionTextController.collect(),
      optionBroadcastTextId: optionBroadcastTextIdController.collect(),
      optionType: optionTypeController.collect(),
      optionNpcFlag: optionNpcFlagController.collect(),
      actionMenuId: actionMenuIdController.collect(),
      actionPoiId: actionPoiIdController.collect(),
      boxCoded: boxCodedController.collect(),
      boxMoney: boxMoneyController.collect(),
      boxText: boxTextController.collect(),
      boxBroadcastTextId: boxBroadcastTextIdController.collect(),
      verifiedBuild: verifiedBuildController.collect(),
    );
  }
}
