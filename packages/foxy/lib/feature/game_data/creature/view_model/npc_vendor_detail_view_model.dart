import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/npc_vendor_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Detail ViewModel for standalone `npc_vendor` records.
class NpcVendorDetailViewModel with FieldControllerMixin {
  final _repository = GetIt.instance.get<NpcVendorRepository>();

  final entity = signal<NpcVendorEntity?>(null);
  final persistedKey = signal<NpcVendorKey?>(null);
  final loading = signal(false);
  final submitting = signal(false);
  final errorMessage = signal<FoxyMessage?>(null);

  late final entryController = registerController(IntFieldController());
  late final slotController = registerController(IntFieldController());
  late final itemController = registerController(IntFieldController());
  late final maxcountController = registerController(IntFieldController());
  late final incrtimeController = registerController(IntFieldController());
  late final extendedCostController = registerController(IntFieldController());
  late final verifiedBuildController = registerController(IntFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  void dispose() => disposeControllers();

  Future<void> initSignals({NpcVendorKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        const blank = NpcVendorEntity();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final record = await _repository.getNpcVendor(key);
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
        'Failed to load npc_vendor detail',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } finally {
      if (!isDisposed) loading.value = false;
    }
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (!canSave) throw RecordNotFoundException('detail not loaded');
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      final candidate = _collectCandidate();
      final originalKey = persistedKey.value;
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      if (originalKey == null) {
        await _repository.storeNpcVendor(candidate);
      } else {
        await _repository.updateNpcVendor(originalKey, candidate);
      }
      final nextKey = NpcVendorKey.fromEntity(candidate);
      entity.value = candidate;
      persistedKey.value = nextKey;
      _logActivity(action, nextKey);
    } catch (error) {
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      if (!isDisposed) submitting.value = false;
    }
  });

  void _applyCandidate(NpcVendorEntity candidate) {
    entryController.init(candidate.entry);
    slotController.init(candidate.slot);
    itemController.init(candidate.item);
    maxcountController.init(candidate.maxcount);
    incrtimeController.init(candidate.incrtime);
    extendedCostController.init(candidate.extendedCost);
    verifiedBuildController.init(candidate.verifiedBuild);
  }

  NpcVendorEntity _collectCandidate() {
    return NpcVendorEntity(
      entry: entryController.collect(),
      slot: slotController.collect(),
      item: itemController.collect(),
      maxcount: maxcountController.collect(),
      incrtime: incrtimeController.collect(),
      extendedCost: extendedCostController.collect(),
      verifiedBuild: verifiedBuildController.collect(),
    );
  }

  void _logActivity(ActivityActionType action, NpcVendorKey key) {
    try {
      EntityWrittenEvent.publish(
        GetIt.instance.get<EventBus>(),
        ActivityLogEntity(
          module: 'npc_vendor',
          actionType: action,
          entityName: '${key.entry}:${key.item}',
          createdAt: DateTime.now(),
        ),
      );
    } catch (_) {}
  }
}
