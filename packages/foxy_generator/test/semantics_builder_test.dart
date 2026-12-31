import 'dart:io';

import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:foxy_generator/src/semantics/semantics_model.dart';
import 'package:test/test.dart';

import 'generator_test_support.dart';

void main() {
  test(
    'aggregates @FoxyFieldMeaning declarations into the creature domain part',
    () async {
      await testBuilder(
        foxySemanticsBuilder(BuilderOptions.empty),
        _assets(_meaningEntitySource),
        isInput: (assetId) => assetId == _semanticsInputAsset,
        outputs: _semanticsOutputs(
          creature: allOf(<Matcher>[
            contains("part of 'game_data_field_semantics.dart';"),
            contains(
              'const _creatureSemantics = '
              '<String, Map<String, ColumnSemantics>>{',
            ),
            contains("'creature_template':"),
            contains('ColumnSemantics.enumValues('),
            contains("FoxyMessage.of(FoxyMessageId.sampleType)"),
            contains("1: FoxyMessage.literal('野兽')"),
            contains('ColumnSemantics.flags('),
            contains(
              "ColumnFlag(value: 1, label: FoxyMessage.literal('不可攻击'))",
            ),
            contains('ColumnSemantics.reference('),
            contains("table: 'creature_loot_template'"),
            contains("negativeMeaning: FoxyMessage.literal('Negative ID')"),
            contains("'payload': ColumnSemantics.conditional("),
            contains("dependsOn: ['type', 'unit_flags']"),
            contains('branches: CodegenBranches.payload'),
          ]),
        ),
      );
    },
  );

  test('writes one part per game data domain', () async {
    final assets = _assets(_meaningEntitySource)
      ..[_dialogueEntityAsset] = _dialogueEntitySource;
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      assets,
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: _semanticsOutputs(
        creature: allOf(
          contains("'creature_template':"),
          isNot(contains("'gossip_menu_option':")),
        ),
        dialogue: allOf(
          contains("'gossip_menu_option':"),
          isNot(contains("'creature_template':")),
        ),
        others: contains(
          'Semantics = <String, Map<String, ColumnSemantics>>{}',
        ),
      ),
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
      outputs: _semanticsOutputs(
        creature: allOf(<Matcher>[
          isNot(contains("'rank':")),
          isNot(contains("'extra_flags':")),
          isNot(contains("'dynamic_value':")),
          contains('label: FoxyMessage.of(FoxyMessageId.sampleType)'),
          isNot(contains('选择器类型')),
          isNot(contains('只在界面显示')),
        ]),
      ),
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

  @FoxyFieldMeaning.number(FoxyMessage.literal('Seconds'), specialValues: {0: FoxyMessage.literal('None')})
  @FoxyFullField('seconds')
  final int seconds = 0;""");
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      _assets(source),
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: _semanticsOutputs(
        creature: allOf(
          contains('ColumnSemantics.enumList('),
          contains('ColumnSemantics.number('),
          contains('specialValues:'),
          contains("FoxyMessage.literal('None')"),
        ),
      ),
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
      _assets(
        _meaningEntitySource.replaceFirst(
          "FoxyMessage.literal('Negative ID')",
          "FoxyMessage.literal('   ')",
        ),
      ),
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
            "negativeMeaning: FoxyMessage.literal('Negative ID'),",
            "negativeMeaning: FoxyMessage.literal('Negative ID'), description: FoxyMessage.literal('关联掉落表编号'),",
          )
          .replaceFirst('  final int payload;', """  final int payload;

  @FoxyFieldMeaning.number(FoxyMessage.literal('倍率'), description: FoxyMessage.literal('基础数值乘算倍率'))
  @FoxyFullField('modifier')
  final double modifier = 1.0;

  @FoxyFieldMeaning.text(FoxyMessage.literal('脚本名'), description: FoxyMessage.literal('绑定服务端 C++ 脚本名称'))
  @FoxyFullField('ScriptName')
  final String scriptName = '';""");
      await testBuilder(
        foxySemanticsBuilder(BuilderOptions.empty),
        _assets(source),
        isInput: (assetId) => assetId == _semanticsInputAsset,
        outputs: _semanticsOutputs(
          creature: allOf(
            contains("'modifier': ColumnSemantics.number("),
            contains("description: FoxyMessage.literal('基础数值乘算倍率')"),
            contains("'ScriptName': ColumnSemantics.text("),
            contains("description: FoxyMessage.literal('绑定服务端 C++ 脚本名称')"),
            contains("description: FoxyMessage.literal('关联掉落表编号')"),
          ),
        ),
      );
    },
  );

  test('rejects empty description and invalid text/number storage', () async {
    final emptyDesc = _meaningEntitySource.replaceFirst(
      "negativeMeaning: FoxyMessage.literal('Negative ID'),",
      "negativeMeaning: FoxyMessage.literal('Negative ID'), description: FoxyMessage.literal('   '),",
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

  @FoxyFieldMeaning.number(FoxyMessage.literal('纯数字'))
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

  @FoxyFieldMeaning.text(FoxyMessage.literal('错误文本'), description: FoxyMessage.literal('说明'))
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

  test('rejects meanings outside a game data domain', () async {
    final assets = _assets(_meaningEntitySource)
      ..remove(_meaningEntityAsset)
      ..[_shellEntityAsset] = _meaningEntitySource;
    final logs = <String>[];
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      assets,
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );
    expect(
      logContains(
        logs,
        'requires the entity to live under lib/feature/game_data/<domain>/entity/',
      ),
      isTrue,
    );
  });

  test('rejects unsupported game data domains', () async {
    final assets = _assets(_meaningEntitySource)
      ..remove(_meaningEntityAsset)
      ..[_legacyEntityAsset] = _meaningEntitySource;
    final logs = <String>[];
    await testBuilder(
      foxySemanticsBuilder(BuilderOptions.empty),
      assets,
      isInput: (assetId) => assetId == _semanticsInputAsset,
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );
    expect(logContains(logs, 'Unsupported game data domain "legacy"'), isTrue);
  });

  test('rejects a physical table declared in two domains', () async {
    final assets = _assets(_meaningEntitySource)
      ..[_dialogueEntityAsset] = _meaningEntitySource.replaceAll(
        'CodegenMeaningEntity',
        'CodegenDialogueEntity',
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
      logContains(
        logs,
        'Table "creature_template" declares @FoxyFieldMeaning in both '
        '"creature" and "dialogue"',
      ),
      isTrue,
    );
  });
}

const _dialogueEntityAsset =
    'foxy|lib/feature/game_data/dialogue/entity/codegen_dialogue_entity.dart';

const _dialogueEntitySource = r'''
import 'package:foxy_annotation/src/entity_annotations.dart';
import 'package:foxy_annotation/src/semantic_annotations.dart';
import 'package:foxy_i18n/message.dart';

@FoxyFullEntity(table: 'gossip_menu_option')
class CodegenDialogueEntity {
  @FoxyFieldMeaning.reference(
    FoxyMessage.literal('菜单'),
    table: 'gossip_menu',
    column: 'entry',
  )
  @FoxyFullField('menu_id')
  final int menuId;

  const CodegenDialogueEntity({this.menuId = 0});
}
''';

const _i18nMessageStub = r'''
enum FoxyMessageId {
  sampleType('sample.type');

  final String path;
  const FoxyMessageId(this.path);
}

base class FoxyMessage {
  final FoxyMessageId? id;
  final String? literal;
  final List<Object> args;

  const FoxyMessage.of(FoxyMessageId this.id, [this.args = const []])
    : literal = null;

  const FoxyMessage.literal(String this.literal) : id = null, args = const [];
}

abstract final class FoxyMetadataMessages {
  static const sampleType = FoxyMessage.of(FoxyMessageId.sampleType);
}
''';

const _legacyEntityAsset =
    'foxy|lib/feature/game_data/legacy/entity/codegen_legacy_entity.dart';

const _meaningEntityAsset =
    'foxy|lib/feature/game_data/creature/entity/codegen_meaning_entity.dart';

const _meaningEntitySource = r'''
import 'package:foxy_annotation/src/entity_annotations.dart';
import 'package:foxy_annotation/src/semantic_annotations.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/message.dart';

part 'codegen_meaning_entity.g.dart';

@FoxyFullEntity(table: 'creature_template')
class CodegenMeaningEntity with _CodegenMeaningEntityMixin {
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.sampleType,
    values: {1: FoxyMessage.literal('野兽'), 4: FoxyMessage.literal('元素生物')},
  )
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.flags(
    FoxyMessage.literal('单位标志'),
    flags: [FlagItem(1, FoxyMessage.literal('不可攻击'))],
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.reference(
    FoxyMessage.literal('掉落模板'),
    table: 'creature_loot_template',
    column: 'entry',
    negativeMeaning: FoxyMessage.literal('Negative ID'),
  )
  @FoxyFullField('lootid')
  final int lootId;

  @FoxyFieldMeaning.conditional(
    FoxyMessage.literal('参数'),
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
import 'package:foxy_i18n/message.dart';

part 'game_data_field_semantics.creature.g.dart';
part 'game_data_field_semantics.dialogue.g.dart';
part 'game_data_field_semantics.item.g.dart';
part 'game_data_field_semantics.loot.g.dart';
part 'game_data_field_semantics.quest.g.dart';
part 'game_data_field_semantics.reference.g.dart';
part 'game_data_field_semantics.rule.g.dart';
part 'game_data_field_semantics.spell.g.dart';
part 'game_data_field_semantics.world.g.dart';

abstract final class GameDataFieldSemantics {
  static const values = <String, Map<String, ColumnSemantics>>{
    ..._creatureSemantics,
    ..._dialogueSemantics,
    ..._itemSemantics,
    ..._lootSemantics,
    ..._questSemantics,
    ..._referenceSemantics,
    ..._ruleSemantics,
    ..._spellSemantics,
    ..._worldSemantics,
  };
}
''';

const _shellEntityAsset =
    'foxy|lib/feature/shell/entity/codegen_shell_entity.dart';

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
import 'package:foxy_i18n/message.dart';

class FoxyEnumPicker<T> {
  FoxyEnumPicker({
    required T controller,
    Map<int, FoxyMessage>? options,
    String? title,
  });
}

class FoxyFlagPicker {
  FoxyFlagPicker({required int controller, required List<FlagItem> flags});
}

const codegenRankOptions = <int, FoxyMessage>{
  0: FoxyMessage.literal('普通'),
  1: FoxyMessage.literal('精英'),
};
const codegenFlags = [FlagItem(4, FoxyMessage.literal('隐藏'))];

class CodegenViewListViewModel {
  final int rankController = 0;
  final int extraFlagsController = 0;
  final int typeController = 0;
  final int dynamicValueController = 0;
}

Object codegenView(
  CodegenViewListViewModel viewModel,
  Map<int, FoxyMessage> options,
) => [
  FoxyEnumPicker<int>(
    controller: viewModel.rankController,
    options: codegenRankOptions,
    title: '生物等级',
  ),
  FoxyFlagPicker(
    controller: viewModel.extraFlagsController,
    flags: codegenFlags,
  ),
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
  'foxy_i18n|lib/message.dart': _i18nMessageStub,
  _meaningEntityAsset: entitySource,
  _semanticsInputAsset: _semanticsInputSource,
  'foxy_game|lib/definition.dart':
      "export 'package:foxy_game/src/definition/flag_item.dart';",
  'foxy_game|lib/src/definition/flag_item.dart': File(
    '../foxy_game/lib/src/definition/flag_item.dart',
  ).readAsStringSync(),
};

String _semanticsOutputAsset(String domain) =>
    'foxy|lib/feature/game_data/semantics/'
    'game_data_field_semantics.$domain.g.dart';

Map<String, Object> _semanticsOutputs({
  Matcher? creature,
  Matcher? dialogue,
  Matcher? others,
}) => {
  for (final domain in semanticsDomains)
    _semanticsOutputAsset(domain): decodedMatches(switch (domain) {
      'creature' => creature ?? anything,
      'dialogue' => dialogue ?? anything,
      _ => others ?? anything,
    }),
};
