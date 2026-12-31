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
    FoxyMetadataCreatureMessages.creatureTextLanguage,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('LanguageID')
  final int languageId;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyMetadataDialogueMessages.broadcastTextMaleText,
    description: FoxyMetadataDialogueMessages.broadcastTextMaleTextDescription,
  )
  @FoxyFullField('MaleText')
  final String maleText;

  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyMetadataDialogueMessages.broadcastTextFemaleText,
    description:
        FoxyMetadataDialogueMessages.broadcastTextFemaleTextDescription,
  )
  @FoxyFullField('FemaleText')
  final String femaleText;

  @FoxyFieldMeaning.reference(
    FoxyMetadataDialogueMessages.broadcastTextEmoteId1,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('EmoteID1')
  final int emoteId1;

  @FoxyFieldMeaning.reference(
    FoxyMetadataDialogueMessages.broadcastTextEmoteId2,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('EmoteID2')
  final int emoteId2;

  @FoxyFieldMeaning.reference(
    FoxyMetadataDialogueMessages.broadcastTextEmoteId3,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('EmoteID3')
  final int emoteId3;

  @FoxyFieldMeaning.number(
    FoxyMetadataDialogueMessages.broadcastTextEmoteDelay1,
    description:
        FoxyMetadataDialogueMessages.broadcastTextEmoteDelay1Description,
  )
  @FoxyFullField('EmoteDelay1')
  final int emoteDelay1;

  @FoxyFieldMeaning.number(
    FoxyMetadataDialogueMessages.broadcastTextEmoteDelay2,
    description:
        FoxyMetadataDialogueMessages.broadcastTextEmoteDelay2Description,
  )
  @FoxyFullField('EmoteDelay2')
  final int emoteDelay2;

  @FoxyFieldMeaning.number(
    FoxyMetadataDialogueMessages.broadcastTextEmoteDelay3,
    description:
        FoxyMetadataDialogueMessages.broadcastTextEmoteDelay3Description,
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
