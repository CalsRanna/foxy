import 'package:foxy/feature/game_data/quest/entity/quest_faction_reward_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_faction_reward_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'quest_faction_reward_list_view_model.g.dart';

@FoxyListViewModel()
class QuestFactionRewardListViewModel
    with
        FieldControllerMixin,
        QueryVersionMixin,
        _QuestFactionRewardListViewModelMixin {
  final _hasAvailableId = signal(false);

  bool get canCopy => canCreate;

  bool get canCreate =>
      !loading.value && !submitting.value && _hasAvailableId.value;

  // Create and copy both allocate ID 1 or 2. For this fixed table, derive
  // capacity and the filtered list from the same unfiltered snapshot.
  @override
  Future<void> _refresh() async {
    final token = ++_refreshToken;
    final filter = _collectFilter();
    final currentPage = page.value;
    loading.value = true;
    errorMessage.value = null;
    lastRefreshFailure = null;
    refreshError.value = null;
    try {
      final rows = await _repository.getQuestFactionRewards();
      if (token != _refreshToken || isDisposed) return;
      final ids = rows.map((row) => row.id).toSet();
      final matches = rows.where(
        (row) => filter.id == 0 || row.id == filter.id,
      );
      items.value = matches
          .skip((currentPage - 1) * pageSize)
          .take(pageSize)
          .map((row) => BriefQuestFactionRewardEntity.fromJson(row.toJson()))
          .toList();
      total.value = matches.length;
      _hasAvailableId.value = !ids.contains(1) || !ids.contains(2);
    } catch (error) {
      if (token != _refreshToken || isDisposed) return;
      _hasAvailableId.value = false;
      final failure = FoxyTexts.msg.errors.refreshFailed(
        FoxyExceptions.describe(error),
      );
      lastRefreshFailure = failure;
      errorMessage.value = FoxyTexts.chinese.resolve(failure);
      refreshError.value = errorMessage.value;
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }
}
