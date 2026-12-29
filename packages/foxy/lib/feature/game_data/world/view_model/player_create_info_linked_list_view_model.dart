import 'dart:math';

import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:signals/signals.dart';

/// Child tabs share a race/class parent, but each table decides how that
/// parent matches wildcard rows and how to initialize its draft.
abstract class PlayerCreateInfoLinkedListViewModel<K extends Object, R> {
  final linkKey = signal<PlayerCreateInfoKey?>(null);
  final items = signal<List<R>>([]);
  final editingKey = signal<K?>(null);
  final selectedKey = signal<K?>(null);
  final page = signal(1);
  final total = signal(0);
  final queryVersion = signal(0);
  final loading = signal(false);
  final submitting = signal(false);
  final errorMessage = signal<String?>(null);
  FoxyMessage? lastRefreshFailure;
  final refreshError = signal<String?>(null);

  int _refreshToken = 0;
  int _interactionToken = 0;

  int get pageSize;

  int beginInteraction() => ++_interactionToken;

  Future<int> countRows(PlayerCreateInfoKey link);

  Future<List<R>> fetchRows(PlayerCreateInfoKey link, int page);

  Future<void> initSignals({required PlayerCreateInfoKey linkKey}) =>
      setLinkKey(linkKey);

  bool isCurrentInteraction(int token, PlayerCreateInfoKey link) =>
      token == _interactionToken && linkKey.value == link;

  Future<void> paginate(int page) async {
    _interactionToken++;
    this.page.value = page;
    queryVersion.value++;
    await refresh();
  }

  Future<void> refresh() async {
    final link = linkKey.value;
    if (link == null) return;
    final currentPage = page.value;
    final token = ++_refreshToken;
    loading.value = true;
    errorMessage.value = null;
    lastRefreshFailure = null;
    refreshError.value = null;
    try {
      final count = await countRows(link);
      if (token != _refreshToken) return;
      final lastPage = max(1, (count / pageSize).ceil());
      final nextPage = min(currentPage, lastPage);
      final data = await fetchRows(link, nextPage);
      if (token != _refreshToken) return;
      if (nextPage != currentPage) queryVersion.value++;
      page.value = nextPage;
      items.value = data;
      total.value = count;
      editingKey.value = null;
      selectedKey.value = null;
    } catch (error, stackTrace) {
      if (token != _refreshToken) return;
      LoggerUtil.instance.e(
        'Failed to refresh linked list',
        error: error,
        stackTrace: stackTrace,
      );
      final failure = FoxyExceptions.describe(error);
      lastRefreshFailure = failure;
      errorMessage.value = FoxyTexts.chinese.resolve(failure);
      refreshError.value = errorMessage.value;
    } finally {
      if (token == _refreshToken) loading.value = false;
    }
  }

  void resetDraft(PlayerCreateInfoKey link);

  Future<void> setLinkKey(PlayerCreateInfoKey linkKey) async {
    _interactionToken++;
    if (this.linkKey.value != linkKey) {
      items.value = [];
      total.value = 0;
      page.value = 1;
      queryVersion.value++;
    }
    this.linkKey.value = linkKey;
    editingKey.value = null;
    selectedKey.value = null;
    resetDraft(linkKey);
    await refresh();
  }
}
