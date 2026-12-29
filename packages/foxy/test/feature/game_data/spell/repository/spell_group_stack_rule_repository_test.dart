import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_group_stack_rule_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_group_stack_rule_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

void main() {
  late _SpellGroupDriver driver;
  late SpellGroupStackRuleRepository repository;

  setUp(() {
    driver = _SpellGroupDriver(
      stackRules: {
        1001: {'group_id': 1001, 'stack_rule': 1, 'description': 'Well Fed'},
      },
      members: [
        {'id': 1001, 'spell_id': 33254},
        {'id': 1001, 'spell_id': 33256},
        {'id': 1012, 'spell_id': 48161},
        {'id': 1012, 'spell_id': 48162},
        {'id': 1012, 'spell_id': 48163},
      ],
    );
    repository = _Repository(Laconic(driver));
  });

  test('Lists and counts both stack-ruled and ruleless spell groups', () async {
    final total = await repository.countSpellGroupStackRules();
    final rows = await repository.getBriefSpellGroupStackRules();

    expect(total, 2);
    expect(rows.map((r) => r.groupId), [1001, 1012]);

    expect(rows[0].hasStackRule, isTrue);
    expect(rows[0].memberCount, 2);
    expect(FoxyTexts.chinese.resolve(rows[0].stackRuleLabel), '同组互斥');
    expect(rows[0].description, 'Well Fed');

    expect(rows[1].hasStackRule, isFalse);
    expect(rows[1].memberCount, 3);
    expect(FoxyTexts.chinese.resolve(rows[1].stackRuleLabel), '未配置');
    expect(rows[1].description, isEmpty);
  });

  test('Filters unified groups by groupId and description', () async {
    final byId = await repository.getBriefSpellGroupStackRules(
      filter: const SpellGroupStackRuleFilter(groupId: 1012),
    );
    expect(byId.map((r) => r.groupId), [1012]);
    expect(
      await repository.countSpellGroupStackRules(
        filter: const SpellGroupStackRuleFilter(groupId: 1012),
      ),
      1,
    );

    final byDesc = await repository.getBriefSpellGroupStackRules(
      filter: const SpellGroupStackRuleFilter(description: 'Well'),
    );
    expect(byDesc.map((r) => r.groupId), [1001]);
  });

  test(
    'createSpellGroupStackRule allocates above max of both tables',
    () async {
      final created = await repository.createSpellGroupStackRule();
      expect(created.groupId, 1013);
    },
  );

  test('hasSpellGroupMembers detects groups without stack rules', () async {
    expect(await repository.hasSpellGroupMembers(1012), isTrue);
    expect(await repository.hasSpellGroupMembers(9999), isFalse);
  });

  test(
    'copySpellGroupStackRule copies ruleless group members cleanly',
    () async {
      final copiedId = await repository.copySpellGroupStackRule(1012);

      expect(copiedId, 1013);
      expect(driver.stackRules.containsKey(1013), isFalse);
      expect(
        driver.members.where((m) => m['id'] == 1013).map((m) => m['spell_id']),
        [48161, 48162, 48163],
      );
    },
  );

  test('copySpellGroupStackRule copies both stack rule and members', () async {
    final copiedId = await repository.copySpellGroupStackRule(1001);

    expect(copiedId, 1013);
    expect(driver.stackRules[1013]?['description'], 'Well Fed');
    expect(
      driver.members.where((m) => m['id'] == 1013).map((m) => m['spell_id']),
      [33254, 33256],
    );
  });

  test('destroySpellGroupStackRule deletes ruleless group members', () async {
    await repository.destroySpellGroupStackRule(1012);

    expect(driver.members.where((m) => m['id'] == 1012), isEmpty);
  });

  test(
    'destroySpellGroupStackRule deletes both stack rule and members',
    () async {
      await repository.destroySpellGroupStackRule(1001);

      expect(driver.stackRules.containsKey(1001), isFalse);
      expect(driver.members.where((m) => m['id'] == 1001), isEmpty);
    },
  );

  test('destroySpellGroupStackRule throws when group does not exist', () async {
    await expectLater(
      repository.destroySpellGroupStackRule(9999),
      throwsA(isA<RecordNotFoundException>()),
    );
  });
}

class _Repository extends SpellGroupStackRuleRepository {
  @override
  final Laconic laconic;

  _Repository(this.laconic);
}

class _SpellGroupDriver extends Fake implements DatabaseDriver {
  final Map<int, Map<String, Object?>> stackRules;
  final List<Map<String, Object?>> members;

  @override
  final SqlGrammar grammar = MysqlGrammar();

  _SpellGroupDriver({required this.stackRules, required this.members});

  @override
  Future<int> affectingStatement(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    final lower = sql.toLowerCase();
    if (lower.startsWith('delete from') &&
        lower.contains('spell_group_stack_rules')) {
      final groupId = params.first! as int;
      return stackRules.remove(groupId) == null ? 0 : 1;
    }
    if (lower.startsWith('delete from') && lower.contains('spell_group')) {
      final id = params[0]! as int;
      final spellId = params[1]! as int;
      final before = members.length;
      members.removeWhere((m) => m['id'] == id && m['spell_id'] == spellId);
      return before - members.length;
    }
    throw UnimplementedError('Unexpected affectingStatement: $sql ($params)');
  }

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    final lower = sql.toLowerCase();

    if (lower.contains('union')) {
      final groupIds = <int>{
        ...stackRules.keys,
        ...members.map((m) => m['id']! as int),
      }.toList()..sort();

      var filtered = groupIds.map((groupId) {
        final rule = stackRules[groupId];
        final memberCount = members.where((m) => m['id'] == groupId).length;
        return {
          'group_id': groupId,
          'stack_rule': rule?['stack_rule'] ?? 0,
          'description': rule?['description'] ?? '',
          'hasStackRule': rule != null ? 1 : 0,
          'memberCount': memberCount,
        };
      }).toList();

      var paramIndex = 0;
      if (lower.contains('g.group_id = ?')) {
        final target = params[paramIndex++]! as int;
        filtered = filtered.where((row) => row['group_id'] == target).toList();
      }
      if (lower.contains('sr.`description` like ?')) {
        final pattern = (params[paramIndex++]! as String).replaceAll('%', '');
        filtered = filtered
            .where((row) => (row['description']! as String).contains(pattern))
            .toList();
      }

      if (lower.contains('count(*) as aggregate')) {
        return [
          LaconicResult.fromMap({'aggregate': filtered.length}),
        ];
      }

      final limit = params[paramIndex++]! as int;
      final offset = params[paramIndex++]! as int;
      final page = filtered.skip(offset).take(limit).toList();
      return page.map(LaconicResult.fromMap).toList();
    }

    if (lower.contains('max(`group_id`) as max_id')) {
      final maxId = stackRules.isEmpty
          ? null
          : stackRules.keys.reduce((a, b) => a > b ? a : b);
      return [
        LaconicResult.fromMap({'max_id': maxId}),
      ];
    }

    if (lower.contains('max(`id`) as max_id')) {
      final maxId = members.isEmpty
          ? null
          : members.map((m) => m['id']! as int).reduce((a, b) => a > b ? a : b);
      return [
        LaconicResult.fromMap({'max_id': maxId}),
      ];
    }

    if (lower.contains('spell_group_stack_rules')) {
      final key = params.first! as int;
      final rule = stackRules[key];
      return rule == null ? [] : [LaconicResult.fromMap(rule)];
    }

    if (lower.contains('spell_group')) {
      final key = params.first! as int;
      final matching = members.where((m) => m['id'] == key).toList();
      if (lower.contains('count(')) {
        return [
          LaconicResult.fromMap({'aggregate': matching.length}),
        ];
      }
      return matching.map(LaconicResult.fromMap).toList();
    }

    throw UnimplementedError('Unexpected select: $sql ($params)');
  }

  @override
  Future<void> statement(String sql, [List<Object?> params = const []]) async {
    final lower = sql.toLowerCase();
    if (lower.startsWith('insert into `spell_group_stack_rules`') ||
        lower.startsWith('insert into spell_group_stack_rules')) {
      final groupId = params[0]! as int;
      stackRules[groupId] = {
        'group_id': groupId,
        'stack_rule': params[1],
        'description': params[2],
      };
      return;
    }
    if (lower.startsWith('insert into `spell_group`') ||
        lower.startsWith('insert into spell_group')) {
      members.add({'id': params[0]! as int, 'spell_id': params[1]! as int});
      return;
    }
    throw UnimplementedError('Unexpected statement: $sql ($params)');
  }
}
