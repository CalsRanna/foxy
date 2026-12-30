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
    FoxyConstMessages.metadataCreatureDefaultTrainerCreatureId,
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
    FoxyConstMessages.metadataCreatureTextText,
    description: FoxyConstMessages.metadataCreatureTextTextDescription,
  )
  @FoxyFullField('Text')
  final String text;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTextType,
    values: CreatureTextConstants.chatTypes,
  )
  @FoxyFullField('Type')
  final int type;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTextLanguage,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('Language')
  final int language;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTextProbability,
    description: FoxyConstMessages.metadataCreatureTextProbabilityDescription,
  )
  @FoxyFullField('Probability')
  final double probability;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureAddonEmote,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('Emote')
  final int emote;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTextDuration,
    description: FoxyConstMessages.metadataCreatureTextDurationDescription,
  )
  @FoxyFullField('Duration')
  final int duration;

  @FoxyFullField('Sound')
  final int sound;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuBroadcastTextTitle,
    table: 'broadcast_text',
    column: 'ID',
  )
  @FoxyFullField('BroadcastTextId')
  final int broadcastTextId;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTextTextRange,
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
