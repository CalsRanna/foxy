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

  String get roleLabel {
    if (isStarter && isEnder) return '接取与交付';
    if (isStarter) return '接取任务';
    return '交付任务';
  }
}
