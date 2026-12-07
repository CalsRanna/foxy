import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_repository.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/copy_gossip_menu_option_use_case.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/destroy_gossip_menu_option_use_case.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Global list ViewModel for standalone `gossip_menu_option` lookup.
///
/// Covers all rows including orphan menus not present in `gossip_menu`.
class GossipMenuOptionGlobalListViewModel
    with FieldControllerMixin, QueryVersionMixin {
  final _repository = GetIt.instance.get<GossipMenuOptionRepository>();
  final _copyUseCase = GetIt.instance.get<CopyGossipMenuOptionUseCase>();
  final _destroyUseCase = GetIt.instance.get<DestroyGossipMenuOptionUseCase>();

  final items = signal<List<BriefGossipMenuOptionEntity>>(const []);
  final total = signal(0);
  final loading = signal(false);
  final submitting = signal(false);
  final refreshError = signal<String?>(null);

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

  Future<void> initSignals() => _refresh();

  Future<void> paginate(int nextPage) async {
    page.value = nextPage;
    markQueryVersion();
    await _refresh();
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
