import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_event_entity.g.dart';

/// World event definition (`game_event`).
@FoxyBriefEntity()
@FoxyFullEntity(table: 'game_event')
class GameEventEntity with _GameEventEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('eventEntry', key: true)
  final int eventEntry;

  /// Stored as nullable MySQL `timestamp`; empty string maps to SQL `NULL`.
  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataGameEventStartTime,
    description: FoxyConstMessages.metadataGameEventStartTimeDescription,
  )
  @FoxyFullField('start_time')
  final String startTime;

  /// Stored as nullable MySQL `timestamp`; empty string maps to SQL `NULL`.
  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataGameEventEndTime,
    description: FoxyConstMessages.metadataGameEventEndTimeDescription,
  )
  @FoxyFullField('end_time')
  final String endTime;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataGameEventOccurence,
    description: FoxyConstMessages.metadataGameEventOccurenceDescription,
  )
  @FoxyFullField('occurence')
  final int occurence;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTextDuration,
    description: FoxyConstMessages.metadataGameEventLengthDescription,
  )
  @FoxyFullField('length')
  final int length;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuHolidayTitle,
    table: 'foxy.dbc_holidays',
    column: 'ID',
  )
  @FoxyFullField('holiday')
  final int holiday;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataGameEventHolidayStage,
    description: FoxyConstMessages.metadataGameEventHolidayStageDescription,
  )
  @FoxyFullField('holidayStage')
  final int holidayStage;

  @FoxyBriefField()
  @FoxyFullField('description')
  final String description;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSmartScriptEventType,
    values: GameEventConstants.worldEventTypes,
  )
  @FoxyFullField('world_event')
  final int worldEvent;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataGameEventAnnounce,
    values: GameEventConstants.announceModes,
  )
  @FoxyFullField('announce')
  final int announce;

  const GameEventEntity({
    this.eventEntry = 0,
    this.startTime = '',
    this.endTime = '',
    this.occurence = 5184000,
    this.length = 2592000,
    this.holiday = 0,
    this.holidayStage = 0,
    this.description = '',
    this.worldEvent = 0,
    this.announce = 2,
  });

  factory GameEventEntity.fromJson(Map<String, dynamic> json) =>
      _GameEventEntityMixin.fromJson(json);
}
