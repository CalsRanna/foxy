import 'package:foxy/feature/game_data/world/semantics/game_object_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'game_object_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeName')
@FoxyFullEntity(table: 'gameobject_template')
class GameObjectTemplateEntity with _GameObjectTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '类型',
    values: GameObjectConstants.gameObjectTypeOptions,
  )
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.reference(
    '外观模型',
    table: 'foxy.dbc_game_object_display_info',
    column: 'ID',
  )
  @FoxyFullField('displayId')
  final int displayId;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFieldMeaning.text(
    '鼠标图标',
    description:
        '鼠标悬停在对象上时显示的光标图标（如 Interact、Mine、PickHerb、Quest、Speak）；留空使用默认交互光标。',
  )
  @FoxyFullField('IconName')
  final String iconName;

  @FoxyFieldMeaning.text(
    '读条提示文字',
    description: '玩家与该对象交互读条时在施法条上显示的动词文字（例如「正在打开」）；留空则使用默认提示。',
  )
  @FoxyFullField('castBarCaption')
  final String castBarCaption;

  @FoxyFullField('unk1')
  final String unk1;

  @FoxyBriefField()
  @FoxyFieldMeaning.number('模型缩放', description: '游戏对象模型的缩放倍率（1.0 为原始大小）。')
  @FoxyFullField('size')
  final double size;

  @FoxyFieldMeaning.conditional(
    '数据槽位 0',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data0,
  )
  @FoxyFullField('Data0')
  final int data0;

  @FoxyFieldMeaning.conditional(
    '数据槽位 1',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data1,
  )
  @FoxyFullField('Data1')
  final int data1;

  @FoxyFieldMeaning.conditional(
    '数据槽位 2',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data2,
  )
  @FoxyFullField('Data2')
  final int data2;

  @FoxyFieldMeaning.conditional(
    '数据槽位 3',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data3,
  )
  @FoxyFullField('Data3')
  final int data3;

  @FoxyFieldMeaning.conditional(
    '数据槽位 4',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data4,
  )
  @FoxyFullField('Data4')
  final int data4;

  @FoxyFieldMeaning.conditional(
    '数据槽位 5',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data5,
  )
  @FoxyFullField('Data5')
  final int data5;

  @FoxyFieldMeaning.conditional(
    '数据槽位 6',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data6,
  )
  @FoxyFullField('Data6')
  final int data6;

  @FoxyFieldMeaning.conditional(
    '数据槽位 7',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data7,
  )
  @FoxyFullField('Data7')
  final int data7;

  @FoxyFieldMeaning.conditional(
    '数据槽位 8',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data8,
  )
  @FoxyFullField('Data8')
  final int data8;

  @FoxyFieldMeaning.conditional(
    '数据槽位 9',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data9,
  )
  @FoxyFullField('Data9')
  final int data9;

  @FoxyFieldMeaning.conditional(
    '数据槽位 10',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data10,
  )
  @FoxyFullField('Data10')
  final int data10;

  @FoxyFieldMeaning.conditional(
    '数据槽位 11',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data11,
  )
  @FoxyFullField('Data11')
  final int data11;

  @FoxyFieldMeaning.conditional(
    '数据槽位 12',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data12,
  )
  @FoxyFullField('Data12')
  final int data12;

  @FoxyFieldMeaning.conditional(
    '数据槽位 13',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data13,
  )
  @FoxyFullField('Data13')
  final int data13;

  @FoxyFieldMeaning.conditional(
    '数据槽位 14',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data14,
  )
  @FoxyFullField('Data14')
  final int data14;

  @FoxyFieldMeaning.conditional(
    '数据槽位 15',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data15,
  )
  @FoxyFullField('Data15')
  final int data15;

  @FoxyFieldMeaning.conditional(
    '数据槽位 16',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data16,
  )
  @FoxyFullField('Data16')
  final int data16;

  @FoxyFieldMeaning.conditional(
    '数据槽位 17',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data17,
  )
  @FoxyFullField('Data17')
  final int data17;

  @FoxyFieldMeaning.conditional(
    '数据槽位 18',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data18,
  )
  @FoxyFullField('Data18')
  final int data18;

  @FoxyFieldMeaning.conditional(
    '数据槽位 19',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data19,
  )
  @FoxyFullField('Data19')
  final int data19;

  @FoxyFieldMeaning.conditional(
    '数据槽位 20',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data20,
  )
  @FoxyFullField('Data20')
  final int data20;

  @FoxyFieldMeaning.conditional(
    '数据槽位 21',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data21,
  )
  @FoxyFullField('Data21')
  final int data21;

  @FoxyFieldMeaning.conditional(
    '数据槽位 22',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data22,
  )
  @FoxyFullField('Data22')
  final int data22;

  @FoxyFieldMeaning.conditional(
    '数据槽位 23',
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data23,
  )
  @FoxyFullField('Data23')
  final int data23;

  @FoxyFieldMeaning.text(
    'AI 名称',
    description:
        '服务端游戏对象 AI 控制器名（常用 SmartGameObjectAI）；若填写了 ScriptName 则以 C++ 脚本为准。',
  )
  @FoxyFullField('AIName')
  final String aiName;

  @FoxyFieldMeaning.text(
    '脚本名称',
    description: '绑定服务端 C++ 游戏对象脚本名称，优先级高于 AIName；无 C++ 脚本时留空。',
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.number(
    '校验版本号',
    description: '数据来源的客户端版本号，仅用于数据溯源标记，不影响游戏内行为。',
  )
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const GameObjectTemplateEntity({
    this.entry = 0,
    this.type = 0,
    this.displayId = 0,
    this.name = '',
    this.iconName = '',
    this.castBarCaption = '',
    this.unk1 = '',
    this.size = 1.0,
    this.data0 = 0,
    this.data1 = 0,
    this.data2 = 0,
    this.data3 = 0,
    this.data4 = 0,
    this.data5 = 0,
    this.data6 = 0,
    this.data7 = 0,
    this.data8 = 0,
    this.data9 = 0,
    this.data10 = 0,
    this.data11 = 0,
    this.data12 = 0,
    this.data13 = 0,
    this.data14 = 0,
    this.data15 = 0,
    this.data16 = 0,
    this.data17 = 0,
    this.data18 = 0,
    this.data19 = 0,
    this.data20 = 0,
    this.data21 = 0,
    this.data22 = 0,
    this.data23 = 0,
    this.aiName = '',
    this.scriptName = '',
    this.verifiedBuild = 0,
  });

  factory GameObjectTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _GameObjectTemplateEntityMixin.fromJson(json);
}

extension BriefGameObjectTemplateEntityDisplay
    on BriefGameObjectTemplateEntity {
  String get displayName => localeName.isNotEmpty ? localeName : name;
}

extension BriefGameObjectTemplateEntityLabel on BriefGameObjectTemplateEntity {
  /// Game object type label, with the numeric value as a fallback.
  String get typeLabel =>
      GameObjectConstants.gameObjectTypeOptions[type] ?? type.toString();
}
