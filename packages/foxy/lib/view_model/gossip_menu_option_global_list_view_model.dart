import 'package:foxy/entity/gossip_menu_option_entity.dart';
import 'package:foxy/repository/gossip_menu_option_repository.dart';
import 'package:foxy/use_case/gossip_menu/copy_gossip_menu_option_use_case.dart';
import 'package:foxy/use_case/gossip_menu/destroy_gossip_menu_option_use_case.dart';
import 'package:foxy/use_case/gossip_menu/save_gossip_menu_option_use_case.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/view_model/query_version_mixin.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Global lookup & in-place editor ViewModel for `gossip_menu_option`.
///
/// Covers all rows including orphan menus not present in `gossip_menu`.
class GossipMenuOptionGlobalListViewModel
    with FieldControllerMixin, QueryVersionMixin {
  final _repository = GetIt.instance.get<GossipMenuOptionRepository>();
  final _copyUseCase = GetIt.instance.get<CopyGossipMenuOptionUseCase>();
  final _saveUseCase = GetIt.instance.get<SaveGossipMenuOptionUseCase>();
  final _destroyUseCase = GetIt.instance.get<DestroyGossipMenuOptionUseCase>();

  final items = signal<List<BriefGossipMenuOptionEntity>>(const []);
  final total = signal(0);
  final loading = signal(false);
  final submitting = signal(false);
  final refreshError = signal<String?>(null);
  final editingKey = signal<GossipMenuOptionKey?>(null);
  final selectedKey = signal<GossipMenuOptionKey?>(null);

  @override
  final page = signal(1);

  late final filterMenuIdController = registerController(
    StringFieldController(),
  );
  late final filterOptionTextController = registerController(
    StringFieldController(),
  );
  late final filterActionMenuIdController = registerController(
    StringFieldController(),
  );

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

  int _refreshToken = 0;

  Future<void> copy(GossipMenuOptionKey key) async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    try {
      await _copyUseCase.execute(key);
      await _refresh();
    } finally {
      submitting.value = false;
    }
  }

  void create() {
    editingKey.value = null;
    selectedKey.value = null;
    _applyCandidate(const GossipMenuOptionEntity());
  }

  Future<void> destroy(GossipMenuOptionKey key) async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    try {
      await _destroyUseCase.execute(key);
      normalizePageAfterDelete(total.value - 1);
      await _refresh();
    } finally {
      submitting.value = false;
    }
  }

  void dispose() {
    _refreshToken++;
    disposeControllers();
  }

  Future<void> edit(GossipMenuOptionKey key) async {
    final record = await _repository.getGossipMenuOption(key);
    if (record == null) {
      throw RecordNotFoundException('record not found');
    }
    editingKey.value = key;
    selectedKey.value = key;
    _applyCandidate(record);
  }

  Future<void> initSignals() => _refresh();

  Future<void> paginate(int nextPage) async {
    page.value = nextPage;
    markQueryVersion();
    await _refresh();
  }

  Future<void> persist() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    final candidate = _collectCandidate();
    final originalKey = editingKey.value;
    submitting.value = true;
    try {
      final result = await _saveUseCase.execute(
        SaveGossipMenuOptionInput(
          originalKey: originalKey,
          candidate: candidate,
          originalLocaleKey: null,
          localeCandidate: null,
        ),
      );
      editingKey.value = result.persistedKey;
      selectedKey.value = result.persistedKey;
      await _refresh();
    } finally {
      submitting.value = false;
    }
  }

  Future<void> reset() async {
    filterMenuIdController.init('');
    filterOptionTextController.init('');
    filterActionMenuIdController.init('');
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  Future<void> search() async {
    page.value = 1;
    markQueryVersion();
    await _refresh();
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

  Future<void> _refresh() async {
    final token = ++_refreshToken;
    loading.value = true;
    refreshError.value = null;
    final menuId = filterMenuIdController.collect().trim();
    final optionText = filterOptionTextController.collect().trim();
    final actionMenuId = filterActionMenuIdController.collect().trim();
    try {
      final count = await _repository.countAllGossipMenuOptions(
        menuId: menuId,
        optionText: optionText,
        actionMenuId: actionMenuId,
      );
      final rows = await _repository.getAllBriefGossipMenuOptions(
        menuId: menuId,
        optionText: optionText,
        actionMenuId: actionMenuId,
        page: page.value,
      );
      if (token != _refreshToken || isDisposed) return;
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
