import 'package:foxy_i18n/foxy_i18n.dart';

/// A quest associated with a creature or gameobject as starter and/or ender.
final class EntityQuestRelation {
  final int questId;
  final String questTitle;
  final bool isStarter;
  final bool isEnder;

  const EntityQuestRelation({
    required this.questId,
    required this.questTitle,
    required this.isStarter,
    required this.isEnder,
  });

  FoxyMessage get roleLabel {
    if (isStarter && isEnder) {
      return FoxyMetadataQuestMessages.entityQuestRelationQuestStarterOrTurnIn;
    }
    if (isStarter) {
      return FoxyMetadataQuestMessages.entityQuestRelationQuestStarter;
    }
    return FoxyMetadataQuestMessages.entityQuestRelationQuestTurnIn;
  }
}
