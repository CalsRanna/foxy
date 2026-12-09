import 'package:foxy_core/foxy_core.dart';
import 'package:test/test.dart';

void main() {
  group('ActivityLogEntity.fromJson', () {
    test('malformed details degrade to null without failing the entry', () {
      for (final details in ['not json', '{"rows": "not a list"}']) {
        final entity = ActivityLogEntity.fromJson({
          'id': 7,
          'module': 'creature',
          'action_type': 'update',
          'entity_name': '狼',
          'created_at': '2026-01-02T03:04:05',
          'details': details,
        });

        expect(entity.id, 7);
        expect(entity.module, 'creature');
        expect(entity.actionType, ActivityActionType.update);
        expect(entity.entityName, '狼');
        expect(entity.createdAt, DateTime(2026, 1, 2, 3, 4, 5));
        expect(entity.details, isNull);
      }
    });

    test('valid details still parse', () {
      final details = ActivityLogDetails(const [
        ActivityRowChange(
          table: 'creature_template',
          beforeKey: {'entry': 1},
          afterKey: {'entry': 1},
        ),
      ]);

      final entity = ActivityLogEntity.fromJson({
        'id': 7,
        'module': 'creature',
        'action_type': 'update',
        'entity_name': '狼',
        'created_at': '2026-01-02T03:04:05',
        'details': details.toJson(),
      });

      expect(entity.details, isNotNull);
      expect(entity.details!.rows.single.table, 'creature_template');
      expect(entity.details!.toJson(), details.toJson());
    });
  });
}
