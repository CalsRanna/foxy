import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'scaling_stat_distribution_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'foxy.dbc_scaling_stat_distribution')
class ScalingStatDistributionEntity with _ScalingStatDistributionEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataScalingStatDistributionStatId0,
    values: ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
  )
  @FoxyFullField('StatID0')
  final int statId0;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataScalingStatDistributionStatId1,
    values: ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
  )
  @FoxyFullField('StatID1')
  final int statId1;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType2,
    values: ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
  )
  @FoxyFullField('StatID2')
  final int statId2;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType3,
    values: ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
  )
  @FoxyFullField('StatID3')
  final int statId3;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType4,
    values: ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
  )
  @FoxyFullField('StatID4')
  final int statId4;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType5,
    values: ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
  )
  @FoxyFullField('StatID5')
  final int statId5;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType6,
    values: ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
  )
  @FoxyFullField('StatID6')
  final int statId6;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType7,
    values: ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
  )
  @FoxyFullField('StatID7')
  final int statId7;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType8,
    values: ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
  )
  @FoxyFullField('StatID8')
  final int statId8;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType9,
    values: ScalingStatDistributionConstants.scalingStatDistributionStatOptions,
  )
  @FoxyFullField('StatID9')
  final int statId9;

  @FoxyBriefField()
  @FoxyFullField('Bonus0')
  final int bonus0;

  @FoxyBriefField()
  @FoxyFullField('Bonus1')
  final int bonus1;

  @FoxyBriefField()
  @FoxyFullField('Bonus2')
  final int bonus2;

  @FoxyBriefField()
  @FoxyFullField('Bonus3')
  final int bonus3;

  @FoxyBriefField()
  @FoxyFullField('Bonus4')
  final int bonus4;

  @FoxyBriefField()
  @FoxyFullField('Bonus5')
  final int bonus5;

  @FoxyBriefField()
  @FoxyFullField('Bonus6')
  final int bonus6;

  @FoxyBriefField()
  @FoxyFullField('Bonus7')
  final int bonus7;

  @FoxyBriefField()
  @FoxyFullField('Bonus8')
  final int bonus8;

  @FoxyBriefField()
  @FoxyFullField('Bonus9')
  final int bonus9;

  @FoxyBriefField()
  @FoxyFullField('Maxlevel')
  final int maxlevel;

  const ScalingStatDistributionEntity({
    this.id = 0,
    this.statId0 = -1,
    this.statId1 = -1,
    this.statId2 = -1,
    this.statId3 = -1,
    this.statId4 = -1,
    this.statId5 = -1,
    this.statId6 = -1,
    this.statId7 = -1,
    this.statId8 = -1,
    this.statId9 = -1,
    this.bonus0 = 0,
    this.bonus1 = 0,
    this.bonus2 = 0,
    this.bonus3 = 0,
    this.bonus4 = 0,
    this.bonus5 = 0,
    this.bonus6 = 0,
    this.bonus7 = 0,
    this.bonus8 = 0,
    this.bonus9 = 0,
    this.maxlevel = 80,
  });

  factory ScalingStatDistributionEntity.fromJson(Map<String, dynamic> json) =>
      _ScalingStatDistributionEntityMixin.fromJson(json);

  /// Display text for the stat distribution, such as `Agility(300), Health(300)`.
  ///
  /// - Empty slots with ID `-1` are omitted.
  /// - Legacy placeholders with both stat ID and bonus set to zero are omitted.
  /// - Unknown stat IDs are shown as numbers.
  String displayStatsFor(FoxyTexts texts) =>
      ScalingStatDistributionEntity.formatStats(
        [
          statId0,
          statId1,
          statId2,
          statId3,
          statId4,
          statId5,
          statId6,
          statId7,
          statId8,
          statId9,
        ],
        [
          bonus0,
          bonus1,
          bonus2,
          bonus3,
          bonus4,
          bonus5,
          bonus6,
          bonus7,
          bonus8,
          bonus9,
        ],
        texts,
      );

  /// Formats stat slots as display text, such as `Agility(300), Health(300)`.
  ///
  /// Unknown stat IDs are shown as numbers.
  static String formatStats(
    List<int> statIds,
    List<int> bonuses,
    FoxyTexts texts,
  ) {
    final result = StringBuffer();
    for (final (statId, bonus) in statEntries(statIds, bonuses)) {
      final name = ScalingStatDistributionConstants
          .scalingStatDistributionStatOptions[statId];
      if (result.isNotEmpty) result.write(', ');
      result.write('${name == null ? '$statId' : texts.resolve(name)}($bonus)');
    }
    return result.isEmpty ? '-' : result.toString();
  }

  /// Returns the valid stat slots for full and brief entities.
  ///
  /// - Empty slots with ID `-1` are omitted.
  /// - Legacy placeholders with both stat ID and bonus set to zero are omitted.
  static List<(int, int)> statEntries(List<int> statIds, List<int> bonuses) {
    final entries = <(int, int)>[];
    for (var i = 0; i < statIds.length; i++) {
      final statId = statIds[i];
      if (statId < 0) continue; // Empty slot.
      if (statId == 0 && bonuses[i] == 0) continue; // Legacy placeholder.
      entries.add((statId, bonuses[i]));
    }
    return entries;
  }
}

extension BriefScalingStatDistributionEntityDisplay
    on BriefScalingStatDistributionEntity {
  /// Display text for the stat distribution, such as `Agility(300), Health(300)`.
  ///
  /// - Empty slots with ID `-1` are omitted.
  /// - Legacy placeholders with both stat ID and bonus set to zero are omitted.
  /// - Unknown stat IDs are shown as numbers.
  String displayStatsFor(FoxyTexts texts) =>
      ScalingStatDistributionEntity.formatStats(
        [
          statId0,
          statId1,
          statId2,
          statId3,
          statId4,
          statId5,
          statId6,
          statId7,
          statId8,
          statId9,
        ],
        [
          bonus0,
          bonus1,
          bonus2,
          bonus3,
          bonus4,
          bonus5,
          bonus6,
          bonus7,
          bonus8,
          bonus9,
        ],
        texts,
      );
}
