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

  test(
    'generates descriptions on number (int/double), text, and reference fields',
    () async {
      final source = _meaningEntitySource
          .replaceFirst(
            "negativeMeaning: 'Negative ID',",
            "negativeMeaning: 'Negative ID', description: '关联掉落表编号',",
          )
          .replaceFirst('  final int payload;', """  final int payload;

  @FoxyFieldMeaning.number('倍率', description: '基础数值乘算倍率')
  @FoxyFullField('modifier')
  final double modifier = 1.0;

  @FoxyFieldMeaning.text('脚本名', description: '绑定服务端 C++ 脚本名称')
  @FoxyFullField('ScriptName')
  final String scriptName = '';""");
      await testBuilder(
        foxySemanticsBuilder(BuilderOptions.empty),
        _assets(source),
        isInput: (assetId) => assetId == _semanticsInputAsset,
        outputs: {
          _semanticsOutputAsset: decodedMatches(
            allOf(
              contains("'modifier': ColumnSemantics.number("),
              contains("description: '基础数值乘算倍率'"),
              contains("'ScriptName': ColumnSemantics.text("),
              contains("description: '绑定服务端 C++ 脚本名称'"),
              contains("description: '关联掉落表编号'"),
            ),
          ),
        },
      );
    },
  );

  test('rejects empty description and invalid text/number storage', () async {
    final emptyDesc = _meaningEntitySource.replaceFirst(
      "negativeMeaning: 'Negative ID',",
      "negativeMeaning: 'Negative ID', description: '   ',",
    );
    final emptyLogs = <String>[];
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      _assets(emptyDesc),
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {},
      onLog: (record) => emptyLogs.add(record.toString()),
    );
    expect(logContains(emptyLogs, 'empty description'), isTrue);

    final bareNumber = _meaningEntitySource.replaceFirst(
      '  final int payload;',
      """  final int payload;

  @FoxyFieldMeaning.number('纯数字')
  @FoxyFullField('bare')
  final int bare = 0;""",
    );
    final bareLogs = <String>[];
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      _assets(bareNumber),
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {},
      onLog: (record) => bareLogs.add(record.toString()),
    );
    expect(
      logContains(bareLogs, 'requires specialValues or a description'),
      isTrue,
    );

    final wrongText = _meaningEntitySource.replaceFirst(
      '  final int payload;',
      """  final int payload;

  @FoxyFieldMeaning.text('错误文本', description: '说明')
  @FoxyFullField('wrong_text')
  final int wrongText = 0;""",
    );
    final textLogs = <String>[];
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      _assets(wrongText),
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {},
      onLog: (record) => textLogs.add(record.toString()),
    );
    expect(logContains(textLogs, 'requires a String field'), isTrue);
  });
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
