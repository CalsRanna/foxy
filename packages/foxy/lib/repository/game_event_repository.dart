import 'package:foxy/entity/game_event_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'game_event_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('eventEntry', column: 'eventEntry')
@FoxyFilter.text('description')
@FoxyFilter.text('holiday')
class GameEventRepository with RepositoryMixin, _GameEventRepositoryMixin {
  static const _maxEventEntry = 255;

  @override
  Future<int> copyGameEvent(int key) async {
    final source = await getGameEvent(key);
    if (source == null) {
      throw const RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(eventEntry: await _nextEventEntry());
    await storeGameEvent(copied);
    return copied.eventEntry;
  }

  @override
  Future<GameEventEntity> createGameEvent() async {
    return GameEventEntity(eventEntry: await _nextEventEntry());
  }

  @override
  Map<String, dynamic> prepareWriteJson(Map<String, dynamic> json) {
    final normalized = Map<String, dynamic>.of(json);
    normalized['start_time'] = _normalizeTimestamp(
      normalized['start_time'],
      'start_time',
    );
    normalized['end_time'] = _normalizeTimestamp(
      normalized['end_time'],
      'end_time',
    );
    return super.prepareWriteJson(normalized);
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, GameEventFilter? filter) {
    if (filter == null) return builder;
    if (filter.eventEntry.isNotEmpty) {
      builder = builder.where(
        'eventEntry',
        int.tryParse(filter.eventEntry) ?? 0,
      );
    }
    if (filter.description.isNotEmpty) {
      builder = builder.where(
        'description',
        '%${ParseUtil.escapeLike(filter.description)}%',
        comparator: 'like',
      );
    }
    if (filter.holiday.isNotEmpty) {
      builder = builder.where('holiday', int.tryParse(filter.holiday) ?? 0);
    }
    return builder;
  }

  Future<int> _nextEventEntry() async {
    final next = await nextMaxPlusOne(_table, '`eventEntry`');
    if (next > _maxEventEntry) {
      throw const IdExhaustedException(
        'no free tinyint unsigned eventEntry left in game_event',
      );
    }
    return next;
  }

  static String? _normalizeTimestamp(Object? value, String field) {
    if (value == null) return null;
    if (value is DateTime) return _formatSqlTimestamp(value);
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty) return null;
      final parsed = DateTime.tryParse(trimmed.replaceFirst(' ', 'T'));
      if (parsed == null) {
        throw ValidationException('$field must be a valid timestamp or empty');
      }
      return _formatSqlTimestamp(parsed);
    }
    throw ValidationException('$field must be a valid timestamp or empty');
  }

  static String _formatSqlTimestamp(DateTime dt) {
    String pad2(int n) => n.toString().padLeft(2, '0');
    String pad4(int n) => n.toString().padLeft(4, '0');
    return '${pad4(dt.year)}-${pad2(dt.month)}-${pad2(dt.day)} '
        '${pad2(dt.hour)}:${pad2(dt.minute)}:${pad2(dt.second)}';
  }
}
