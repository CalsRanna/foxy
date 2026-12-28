import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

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
    '开始时间',
    description: '事件首次开启的基准时间（YYYY-MM-DD HH:MM:SS）；留空表示无起始时间限制。',
  )
  @FoxyFullField('start_time')
  final String startTime;

  /// Stored as nullable MySQL `timestamp`; empty string maps to SQL `NULL`.
  @FoxyBriefField()
  @FoxyFieldMeaning.text(
    '结束时间',
    description: '事件永久失效的截止时间（YYYY-MM-DD HH:MM:SS）；留空表示按周期持续循环。',
  )
  @FoxyFullField('end_time')
  final String endTime;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '循环周期',
    description: '事件两次开启之间的间隔周期，单位为分钟（例如 1440 表示每天一次，525600 表示每年一次）。',
  )
  @FoxyFullField('occurence')
  final int occurence;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '持续时长',
    description: '每次事件开启后的持续时间，单位为分钟（必须小于循环周期 occurence）。',
  )
  @FoxyFullField('length')
  final int length;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('节日', table: 'foxy.dbc_holidays', column: 'ID')
  @FoxyFullField('holiday')
  final int holiday;

  @FoxyFieldMeaning.number(
    '节日阶段',
    description: '对应 Holidays.dbc 中的阶段序号；用于将同一节日拆分为多个子事件阶段，单阶段事件填 0。',
  )
  @FoxyFullField('holidayStage')
  final int holidayStage;

  @FoxyBriefField()
  @FoxyFullField('description')
  final String description;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '事件类型',
    values: GameEventConstants.worldEventTypes,
  )
  @FoxyFullField('world_event')
  final int worldEvent;

  @FoxyFieldMeaning.enumValues('公告模式', values: GameEventConstants.announceModes)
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
