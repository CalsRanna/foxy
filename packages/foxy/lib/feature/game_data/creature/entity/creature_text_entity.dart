import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_text_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeText')
@FoxyBriefField.text('creatureName')
@FoxyBriefField.text('creatureLocaleName')
@FoxyFullEntity()
class CreatureTextEntity with _CreatureTextEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureDefaultTrainerCreatureId,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('CreatureID', key: true)
  final int creatureId;

  @FoxyBriefField()
  @FoxyFullField('GroupID', key: true)
  final int groupId;

  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyMetadataCreatureMessages.creatureTextText,
    description: FoxyMetadataCreatureMessages.creatureTextTextDescription,
  )
  @FoxyFullField('Text')
  final String text;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTextType,
    values: CreatureTextConstants.chatTypes,
  )
  @FoxyFullField('Type')
  final int type;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTextLanguage,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('Language')
  final int language;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTextProbability,
    description:
        FoxyMetadataCreatureMessages.creatureTextProbabilityDescription,
  )
  @FoxyFullField('Probability')
  final double probability;

  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureAddonEmote,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('Emote')
  final int emote;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTextDuration,
    description: FoxyMetadataCreatureMessages.creatureTextDurationDescription,
  )
  @FoxyFullField('Duration')
  final int duration;

  @FoxyFullField('Sound')
  final int sound;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.broadcastTextTitle,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextId')
  final int broadcastTextId;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTextTextRange,
    values: CreatureTextConstants.textRanges,
  )
  @FoxyFullField('TextRange')
  final int textRange;

  @FoxyBriefField()
  @FoxyFullField('comment')
  final String comment;

  const CreatureTextEntity({
    this.creatureId = 0,
    this.groupId = 0,
    this.id = 0,
    this.text = '',
    this.type = 12,
    this.language = 0,
    this.probability = 100,
    this.emote = 0,
    this.duration = 0,
    this.sound = 0,
    this.broadcastTextId = 0,
    this.textRange = 0,
    this.comment = '',
  });

  factory CreatureTextEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureTextEntityMixin.fromJson(json);
}

extension BriefCreatureTextEntityDisplay on BriefCreatureTextEntity {
  String get displayCreatureName =>
      creatureLocaleName.isNotEmpty ? creatureLocaleName : creatureName;

  String get displayText => localeText.isNotEmpty ? localeText : text;
}
