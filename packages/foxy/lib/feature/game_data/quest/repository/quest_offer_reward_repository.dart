import 'package:foxy/feature/game_data/quest/entity/quest_offer_reward_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'quest_offer_reward_repository.g.dart';

@FoxyRepository(linkKey: ['id'])
class QuestOfferRewardRepository
    with RepositoryMixin, _QuestOfferRewardRepositoryMixin {
  Future<QuestOfferRewardEntity> createQuestOfferReward(int id) async {
    return QuestOfferRewardEntity(id: id);
  }
}
