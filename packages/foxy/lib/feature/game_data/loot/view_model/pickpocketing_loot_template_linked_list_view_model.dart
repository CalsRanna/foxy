import 'dart:math';

import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'pickpocketing_loot_template_linked_list_view_model.g.dart';

@FoxyLinkedListViewModel(flags: {'lootMode'})
class PickpocketingLootTemplateLinkedListViewModel
    with
        FieldControllerMixin,
        _PickpocketingLootTemplateLinkedListViewModelMixin {
  final sharedOwnerCount = signal(0);
  int _sharedCountToken = 0;

  @override
  Future<void> setLinkKey(int linkKey) async {
    await super.setLinkKey(linkKey);
    await _refreshSharedOwnerCount(linkKey);
  }

  Future<void> _refreshSharedOwnerCount(int lootId) async {
    final token = ++_sharedCountToken;
    try {
      final count = await _repository.countSharedOwners(lootId);
      if (token != _sharedCountToken || isDisposed) return;
      sharedOwnerCount.value = count;
    } catch (_) {
      // Warning banner is best-effort; do not block editing on failure.
    }
  }
}
