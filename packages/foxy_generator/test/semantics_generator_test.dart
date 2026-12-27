import 'dart:io';

import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:test/test.dart';

import 'generator_test_support.dart';

void main() {
  test('aggregates @FoxyFieldMeaning declarations into the registry', () async {
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      _assets(_meaningEntitySource),
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {
        _semanticsOutputAsset: decodedMatches(
          allOf(<Matcher>[
            contains('abstract final class GameDataFieldSemantics'),
            contains('static const values'),
            contains("'creature_template':"),
            contains('ColumnSemantics.enumValues('),
            contains("'生物类型'"),
            contains("1: '野兽'"),
            contains('ColumnSemantics.flags('),
            contains("ColumnFlag(value: 1, label: '不可攻击')"),
            contains('ColumnSemantics.reference('),
            contains("table: 'creature_loot_template'"),
            contains("negativeMeaning: 'Negative ID'"),
            contains("'payload': ColumnSemantics.conditional("),
            contains("dependsOn: ['type', 'unit_flags']"),
            contains('branches: CodegenBranches.payload'),
          ]),
        ),
      },
    );
  });

  test('view pickers cannot add or change field meanings', () async {
    final assets = _assets(_meaningEntitySource)
      ..[_viewEntityAsset] = _viewEntitySource
      ..[_viewAsset] = _viewSource;
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      assets,
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {
        _semanticsOutputAsset: decodedMatches(
          allOf(<Matcher>[
            isNot(contains("'rank':")),
            isNot(contains("'extra_flags':")),
            isNot(contains("'dynamic_value':")),
            contains("label: '生物类型'"),
            isNot(contains('选择器类型')),
            isNot(contains('只在界面显示')),
          ]),
        ),
      },
    );
  });

  test('rejects duplicate physical columns across entities', () async {
    final assets = _assets(_meaningEntitySource);
    assets[_viewEntityAsset] = _meaningEntitySource.replaceAll(
      'CodegenMeaningEntity',
      'CodegenViewEntity',
    );
    final logs = <String>[];
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      assets,
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );
    expect(
      logContains(logs, 'declares @FoxyFieldMeaning more than once'),
      isTrue,
    );
  });

  test('generates list and numeric meanings with typed storage', () async {
    final source = _meaningEntitySource
        .replaceFirst(
          'FoxyFieldMeaning.enumValues',
          'FoxyFieldMeaning.enumList',
        )
        .replaceFirst('final int type;', 'final String type;')
        .replaceFirst('this.type = 0', "this.type = ''")
        .replaceFirst('  final String type;', """  final String type;

  @FoxyFieldMeaning.number('Seconds',specialValues:{0:'None'})
  @FoxyFullField('seconds')
  final int seconds=0;""");
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      _assets(source),
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {
        _semanticsOutputAsset: decodedMatches(
          allOf(
            contains('ColumnSemantics.enumList('),
            contains('ColumnSemantics.number('),
            contains('specialValues:'),
            contains('None'),
          ),
        ),
      },
    );
  });

  for (final (annotation, message) in [
    ('enumList', 'requires a String field'),
    ('number', 'requires an int field'),
  ]) {
    test('rejects incorrect storage for $annotation', () async {
      final source = annotation == 'enumList'
          ? _meaningEntitySource.replaceFirst(
              'FoxyFieldMeaning.enumValues',
              'FoxyFieldMeaning.enumList',
            )
          : _meaningEntitySource
                .replaceFirst(
                  'FoxyFieldMeaning.enumValues',
                  'FoxyFieldMeaning.number',
                )
                .replaceFirst('values:', 'specialValues:')
                .replaceFirst('final int type;', 'final String type;')
                .replaceFirst('this.type = 0', "this.type = ''");
      final logs = <String>[];
      await testBuilder(
        foxySemanticsBuilder(BuilderOptions.empty),
        _assets(source),
        isInput: (assetId) => assetId == _semanticsInputAsset,
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(logContains(logs, message), isTrue);
    });
  }

  test('rejects empty negative ID descriptions', () async {
    final logs = <String>[];
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      _assets(_meaningEntitySource.replaceFirst('Negative ID', '   ')),
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );
    expect(logContains(logs, 'empty negativeMeaning'), isTrue);
  });

  test('rejects a meaning without a physical column', () async {
    final source = _meaningEntitySource.replaceFirst(
      "  @FoxyFullField('lootid')\n",
      '',
    );
    final logs = <String>[];

    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      _assets(source),
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );

    expect(logContains(logs, 'requires @FoxyFullField'), isTrue);
  });

  for (final dependency in ['missing', 'type']) {
    test('rejects conditional dependency "$dependency"', () async {
      final source = _meaningEntitySource.replaceFirst(
        "dependsOn: ['type', 'unitFlags']",
        "dependsOn: ['type', '$dependency']",
      );
      final logs = <String>[];
      await testBuilder(
        foxySemanticsBuilder(BuilderOptions.empty),
        _assets(source),
        isInput: (assetId) => assetId == _semanticsInputAsset,
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(
        logContains(logs, 'unknown or repeated dependency "$dependency"'),
        isTrue,
      );
    });
  }
}

const _meaningEntityAsset =
    'foxy|lib/feature/game_data/creature/entity/codegen_meaning_entity.dart';

const _meaningEntitySource = r'''
import 'package:foxy_annotation/src/entity_annotations.dart';
import 'package:foxy_annotation/src/semantic_annotations.dart';
import 'package:foxy_game/definition.dart';

part 'codegen_meaning_entity.g.dart';

@FoxyFullEntity(table: 'creature_template')
class CodegenMeaningEntity with _CodegenMeaningEntityMixin {
  @FoxyFieldMeaning.enumValues('生物类型', values: {1: '野兽', 4: '元素生物'})
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.flags('单位标志', flags: [FlagItem(1, '不可攻击')])
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.reference(
    '掉落模板',
    table: 'creature_loot_template',
    column: 'entry',
    negativeMeaning: 'Negative ID',
  )
  @FoxyFullField('lootid')
  final int lootId;

  @FoxyFieldMeaning.conditional(
    '参数',
    dependsOn: ['type', 'unitFlags'],
    branches: CodegenBranches.payload,
  )
  @FoxyFullField('payload')
  final int payload;

  const CodegenMeaningEntity({
    this.type = 0,
    this.unitFlags = 0,
    this.lootId = 0,
    this.payload = 0,
  });

  factory CodegenMeaningEntity.fromJson(Map<String, dynamic> json) =>
      _CodegenMeaningEntityMixin.fromJson(json);
}

class CodegenBranches {
  static Object payload(List<String> columns) => columns;
}
''';

const _semanticsInputAsset =
    'foxy|lib/feature/game_data/semantics/game_data_field_semantics.dart';

const _semanticsInputSource = '''
import 'package:foxy_agent/foxy_agent.dart';

part 'game_data_field_semantics.g.dart';
''';

const _semanticsOutputAsset =
    'foxy|lib/feature/game_data/semantics/game_data_field_semantics.foxy_semantics.g.part';

const _viewAsset =
    'foxy|lib/feature/game_data/creature/page/codegen/codegen_view.dart';

const _viewEntityAsset =
    'foxy|lib/feature/game_data/creature/entity/codegen_view_entity.dart';

const _viewEntitySource = r'''
import 'package:foxy_annotation/src/entity_annotations.dart';

@FoxyFullEntity(table: 'creature_template')
class CodegenViewEntity {
  @FoxyFullField('rank')
  final int rank;

  @FoxyFullField('extra_flags')
  final int extraFlags;

  @FoxyFullField('type')
  final int type;

  @FoxyFullField('dynamic_value')
  final int dynamicValue;

  const CodegenViewEntity({
    this.rank = 0, this.extraFlags = 0, this.type = 0, this.dynamicValue = 0,
  });
}
''';

const _viewSource = r'''
import 'package:foxy_game/definition.dart';

class FoxyEnumPicker<T> {
  FoxyEnumPicker({
    required T controller,
    Map<int, String>? options,
    String? title,
  });
}

class FoxyFlagPicker {
  FoxyFlagPicker({required int controller, required List<FlagItem> flags});
}

const codegenRankOptions = <int, String>{0: '普通', 1: '精英'};
const codegenFlags = [FlagItem(4, '隐藏')];

class CodegenViewListViewModel {
  final int rankController = 0;
  final int extraFlagsController = 0;
  final int typeController = 0;
  final int dynamicValueController = 0;
}

Object codegenView(CodegenViewListViewModel viewModel, Map<int, String> options) => [
  FoxyEnumPicker<int>(
    controller: viewModel.rankController,
    options: codegenRankOptions,
    title: '生物等级',
  ),
  FoxyFlagPicker(controller: viewModel.extraFlagsController, flags: codegenFlags),
  FoxyEnumPicker<int>(
    controller: viewModel.typeController,
    options: codegenRankOptions,
    title: '选择器类型',
  ),
  FoxyEnumPicker<int>(
    controller: viewModel.dynamicValueController,
    options: options,
    title: '只在界面显示',
  ),
];
''';

Map<String, String> _assets(String entitySource) => {
  annotationAsset: annotationSource,
  'foxy_annotation|lib/src/semantic_annotations.dart': foxyAnnotationSource(
    'src/semantic_annotations.dart',
  ),
  _meaningEntityAsset: entitySource,
  _semanticsInputAsset: _semanticsInputSource,
  ..._gameDefinitionAssets(),
};

/// Provides the real `foxy_game` definition sources so `FlagItem` resolves in
/// the hermetic test build (build_test defaults to the root package only).
Map<String, String> _gameDefinitionAssets() {
  final lib = Directory('../foxy_game/lib');
  final definitionDir = Directory('../foxy_game/lib/src/definition');
  final files = definitionDir
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith('.dart'));
  final assets = <String, String>{
    'foxy_game|lib/definition.dart': File('${lib.path}/definition.dart')
        .readAsStringSync(),
  };
  for (final file in files) {
    final relativePath = file.path
        .substring(lib.path.length + 1)
        .replaceAll(Platform.pathSeparator, '/');
    assets['foxy_game|lib/$relativePath'] = file.readAsStringSync();
  }
  return assets;
}
