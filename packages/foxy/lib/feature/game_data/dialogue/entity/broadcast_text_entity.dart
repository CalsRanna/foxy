import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'broadcast_text_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeMaleText')
@FoxyBriefField.text('localeFemaleText')
@FoxyFullEntity()
class BroadcastTextEntity with _BroadcastTextEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTextLanguage,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('LanguageID')
  final int languageId;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.broadcastTextMaleText,
    description: FoxyMetadataMessages.broadcastTextMaleTextDescription,
  )
  @FoxyFullField('MaleText')
  final String maleText;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.broadcastTextFemaleText,
    description: FoxyMetadataMessages.broadcastTextFemaleTextDescription,
  )
  @FoxyFullField('FemaleText')
  final String femaleText;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.broadcastTextEmoteId1,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('EmoteID1')
  final int emoteId1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.broadcastTextEmoteId2,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('EmoteID2')
  final int emoteId2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.broadcastTextEmoteId3,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('EmoteID3')
  final int emoteId3;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.broadcastTextEmoteDelay1,
    description: FoxyMetadataMessages.broadcastTextEmoteDelay1Description,
  )
  @FoxyFullField('EmoteDelay1')
  final int emoteDelay1;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.broadcastTextEmoteDelay2,
    description: FoxyMetadataMessages.broadcastTextEmoteDelay2Description,
  )
  @FoxyFullField('EmoteDelay2')
  final int emoteDelay2;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.broadcastTextEmoteDelay3,
    description: FoxyMetadataMessages.broadcastTextEmoteDelay3Description,
  )
  @FoxyFullField('EmoteDelay3')
  final int emoteDelay3;

  @FoxyFullField('SoundEntriesId')
  final int soundEntriesId;

  @FoxyFullField('EmotesID')
  final int emotesId;

  @FoxyFullField('Flags')
  final int flags;

  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const BroadcastTextEntity({
    this.id = 0,
    this.languageId = 0,
    this.maleText = '',
    this.femaleText = '',
    this.emoteId1 = 0,
    this.emoteId2 = 0,
    this.emoteId3 = 0,
    this.emoteDelay1 = 0,
    this.emoteDelay2 = 0,
    this.emoteDelay3 = 0,
    this.soundEntriesId = 0,
    this.emotesId = 0,
    this.flags = 0,
    this.verifiedBuild = 0,
  });

  factory BroadcastTextEntity.fromJson(Map<String, dynamic> json) =>
      _BroadcastTextEntityMixin.fromJson(json);

  String get displayText {
    if (maleText.isNotEmpty) return maleText;
    return femaleText;
  }
}

extension BriefBroadcastTextEntityDisplay on BriefBroadcastTextEntity {
  String get displayFemaleText =>
      localeFemaleText.isNotEmpty ? localeFemaleText : femaleText;

  String get displayMaleText =>
      localeMaleText.isNotEmpty ? localeMaleText : maleText;

  String get displayText =>
      displayMaleText.isNotEmpty ? displayMaleText : displayFemaleText;
}
