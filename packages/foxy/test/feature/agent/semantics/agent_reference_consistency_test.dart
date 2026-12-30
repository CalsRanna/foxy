import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  group('GameDataFieldSemantics reference consistency', () {
    late Map<String, Set<String>> entityColumnsByTable;
    late TableCatalog catalog;
    late AgentTool describeReferences;

    setUpAll(() {
      entityColumnsByTable = _loadEntityColumnsByTable();
      final tables = <TableInfo>[];
      final allTableNames = <String>{
        ...entityColumnsByTable.keys,
        ...GameDataFieldSemantics.values.keys,
      };
      for (final qualified in allTableNames) {
        final dot = qualified.indexOf('.');
        final database = dot == -1 ? '' : qualified.substring(0, dot);
        final name = dot == -1 ? qualified : qualified.substring(dot + 1);
        final semanticsByCol =
            GameDataFieldSemantics.values[qualified] ?? const {};
        final colNames = <String>{
          ...?entityColumnsByTable[qualified],
          ...semanticsByCol.keys,
        };
        tables.add(
          TableInfo(
            name: name,
            database: database,
            columns: [
              for (final col in colNames)
                ColumnInfo(name: col, semantics: semanticsByCol[col]),
            ],
          ),
        );
      }
      catalog = TableCatalog(tables);
      describeReferences = createReadOnlyTools(
        catalog: catalog,
        dataSource: _NoopDataSource(),
      ).firstWhere((tool) => tool.name == 'describe_references');
    });

    test(
      'distinguishes signed IDs, negated list IDs and exact quest IDs',
      () async {
        Future<Map<String, Object?>> edge(
          String table,
          String column,
          String target,
        ) async {
          final result = await describeReferences.call({'table': table}) as Map;
          return (result['outgoing'] as List)
              .cast<Map<String, Object?>>()
              .singleWhere(
                (row) =>
                    row['sourceColumn'] == column &&
                    row['targetTable'] == target,
              );
        }

        final proc = await edge('spell_proc', 'SpellId', 'foxy.dbc_spell');
        expect(proc['matchMode'], 'signed');
        expect(proc['negativeMeaning'], contains('所有等级'));
        final vendor = await edge('npc_vendor', 'item', 'npc_vendor');
        expect(vendor['matchMode'], 'negated');
        final item = await edge('npc_vendor', 'item', 'item_template');
        expect(item['matchMode'] ?? 'exact', 'exact');
        final prev = await edge(
          'quest_template_addon',
          'PrevQuestID',
          'quest_template',
        );
        expect(prev['matchMode'], 'signed');
        final next = await edge(
          'quest_template_addon',
          'NextQuestID',
          'quest_template',
        );
        expect(next['matchMode'] ?? 'exact', 'exact');

        final field = GameDataFieldSemantics.values['npc_vendor']!['item']!;
        final row = field.describeForRow('item', {
          'item': -34040,
        }, texts: FoxyTexts.chinese);
        expect(row['value'], -34040);
        expect(
          (row['branch'] as Map)['semantics']['reference']['matchMode'],
          'negated',
        );
        expect(
          field.describeForRow('item', {
            'item': 0,
          }, texts: FoxyTexts.chinese)['status'],
          'unknown',
        );
      },
    );

    test('every reference target column matches exact physical casing on known entity tables', () {
      final mismatches = <String>[];
      for (final entry in GameDataFieldSemantics.values.entries) {
        final sourceTable = entry.key;
        for (final colEntry in entry.value.entries) {
          final sourceCol = colEntry.key;
          for (final ref in _referencesOf(colEntry.value)) {
            final targetCols = entityColumnsByTable[ref.table];
            if (targetCols == null) continue;
            if (!targetCols.contains(ref.column)) {
              mismatches.add(
                '$sourceTable.$sourceCol -> ${ref.table}.${ref.column}',
              );
            }
          }
        }
      }
      expect(mismatches, isEmpty);
    });

    test('column reference semantics match describe_references outgoing edges bidirectionally', () async {
      for (final table in catalog.tables) {
        final expected = <(String, String, String, bool)>{};
        for (final column in table.columns) {
          final sem = column.semantics;
          if (sem == null) continue;
          if (sem.reference != null) {
            final ref = sem.reference!;
            final target = catalog.find(ref.table);
            final targetCol = target?.findColumn(ref.column);
            expect(
              targetCol,
              isNotNull,
              reason:
                  '${table.qualifiedName}.${column.name} references missing '
                  '${ref.table}.${ref.column}',
            );
            expected.add((
              column.name,
              target!.qualifiedName,
              targetCol!.name,
              false,
            ));
          }
          if (sem.kind == ColumnSemanticKind.conditional) {
            for (final branch in sem.branches) {
              final ref = branch.semantics.reference;
              if (ref == null) continue;
              final target = catalog.find(ref.table);
              final targetCol = target?.findColumn(ref.column);
              expect(
                targetCol,
                isNotNull,
                reason:
                    '${table.qualifiedName}.${column.name} branch '
                    '"${branch.label}" references missing '
                    '${ref.table}.${ref.column}',
              );
              expected.add((
                column.name,
                target!.qualifiedName,
                targetCol!.name,
                true,
              ));
            }
          }
        }

        final result = await describeReferences.call({
          'table': table.qualifiedName,
        }) as Map<String, Object?>;
        final outgoing = (result['outgoing'] as List)
            .cast<Map<String, Object?>>();
        final actual = <(String, String, String, bool)>{
          for (final edge in outgoing)
            (
              edge['sourceColumn'] as String,
              edge['targetTable'] as String,
              edge['targetColumn'] as String,
              edge['conditional'] == true,
            ),
        };

        expect(
          actual,
          equals(expected),
          reason: 'Reference mismatch on table ${table.qualifiedName}',
        );
      }
    });

    test('exposes creature_template loot, difficulty, faction, gossip and loot_template edges', () async {
      final creatureRefs = await describeReferences.call({
        'table': 'creature_template',
      }) as Map<String, Object?>;
      final creatureOutgoing = (creatureRefs['outgoing'] as List)
          .cast<Map<String, Object?>>();
      expect(
        creatureOutgoing,
        containsAll([
          {
            'sourceTable': 'creature_template',
            'sourceColumn': 'lootid',
            'targetTable': 'creature_loot_template',
            'targetColumn': 'Entry',
          },
          {
            'sourceTable': 'creature_template',
            'sourceColumn': 'pickpocketloot',
            'targetTable': 'pickpocketing_loot_template',
            'targetColumn': 'Entry',
          },
          {
            'sourceTable': 'creature_template',
            'sourceColumn': 'skinloot',
            'targetTable': 'skinning_loot_template',
            'targetColumn': 'Entry',
          },
          {
            'sourceTable': 'creature_template',
            'sourceColumn': 'difficulty_entry_1',
            'targetTable': 'creature_template',
            'targetColumn': 'entry',
          },
          {
            'sourceTable': 'creature_template',
            'sourceColumn': 'faction',
            'targetTable': 'foxy.dbc_faction_template',
            'targetColumn': 'ID',
          },
          {
            'sourceTable': 'creature_template',
            'sourceColumn': 'gossip_menu_id',
            'targetTable': 'gossip_menu',
            'targetColumn': 'MenuID',
          },
        ]),
      );

      final lootRefs = await describeReferences.call({
        'table': 'creature_loot_template',
      }) as Map<String, Object?>;
      expect(
        lootRefs['incoming'],
        contains(
          equals({
            'sourceTable': 'creature_template',
            'sourceColumn': 'lootid',
            'targetTable': 'creature_loot_template',
            'targetColumn': 'Entry',
          }),
        ),
      );
      expect(
        lootRefs['outgoing'],
        containsAll([
          {
            'sourceTable': 'creature_loot_template',
            'sourceColumn': 'Item',
            'targetTable': 'item_template',
            'targetColumn': 'entry',
            'conditional': true,
            'dependsOn': ['Reference'],
          },
          {
            'sourceTable': 'creature_loot_template',
            'sourceColumn': 'Reference',
            'targetTable': 'reference_loot_template',
            'targetColumn': 'Entry',
          },
        ]),
      );
    });
  });
}

Map<String, Set<String>> _loadEntityColumnsByTable() {
  final dir = Directory('lib');
  final tableAttr = RegExp(r"@FoxyFullEntity\([^)]*table:\s*'([^']+)'");
  final className = RegExp(r'class\s+(\w+)Entity\b');
  final fieldAttr = RegExp(r"@FoxyFullField\('([^']+)'");
  final result = <String, Set<String>>{};

  for (final file in dir.listSync(recursive: true).whereType<File>()) {
    if (!file.path.endsWith('_entity.dart')) continue;
    final content = file.readAsStringSync();
    final String table;
    final explicitTable = tableAttr.firstMatch(content)?.group(1);
    if (explicitTable != null) {
      table = explicitTable;
    } else {
      final cls = className.firstMatch(content)?.group(1);
      if (cls == null) continue;
      table = cls
          .replaceAllMapped(RegExp(r'(?<!^)(?=[A-Z])'), (_) => '_')
          .toLowerCase();
    }
    final cols = [
      for (final match in fieldAttr.allMatches(content)) match.group(1)!,
    ];
    if (cols.isNotEmpty) {
      result.putIfAbsent(table, () => <String>{}).addAll(cols);
    }
  }
  return result;
}

Iterable<ColumnReference> _referencesOf(ColumnSemantics semantics) sync* {
  if (semantics.reference != null) yield semantics.reference!;
  if (semantics.kind == ColumnSemanticKind.conditional) {
    for (final branch in semantics.branches) {
      if (branch.semantics.reference != null) {
        yield branch.semantics.reference!;
      }
    }
  }
}

final class _NoopDataSource implements ReadOnlyDataSource {
  @override
  Future<List<Map<String, Object?>>> querySql(ReadOnlySql sql) async =>
      const [];

  @override
  Future<Map<String, Object?>> serverTime() async => const {};
}
