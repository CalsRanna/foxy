import 'package:foxy/feature/game_data/world/semantics/game_object_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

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
    FoxyConstMessages.metadataCreaturePickerType,
    values: GameObjectConstants.gameObjectTypeOptions,
  )
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataGameObjectTemplateDisplayId,
    table: 'foxy.dbc_game_object_display_info',
    column: 'ID',
  )
  @FoxyFullField('displayId')
  final int displayId;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataGameObjectTemplateIconName,
    description:
        FoxyConstMessages.metadataGameObjectTemplateIconNameDescription,
  )
  @FoxyFullField('IconName')
  final String iconName;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataGameObjectTemplateCastBarCaption,
    description:
        FoxyConstMessages.metadataGameObjectTemplateCastBarCaptionDescription,
  )
  @FoxyFullField('castBarCaption')
  final String castBarCaption;

  @FoxyFullField('unk1')
  final String unk1;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataGameObjectTemplateSize,
    description: FoxyConstMessages.metadataGameObjectTemplateSizeDescription,
  )
  @FoxyFullField('size')
  final double size;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData0,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data0,
  )
  @FoxyFullField('Data0')
  final int data0;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData1,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data1,
  )
  @FoxyFullField('Data1')
  final int data1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData2,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data2,
  )
  @FoxyFullField('Data2')
  final int data2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData3,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data3,
  )
  @FoxyFullField('Data3')
  final int data3;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData4,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data4,
  )
  @FoxyFullField('Data4')
  final int data4;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData5,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data5,
  )
  @FoxyFullField('Data5')
  final int data5;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData6,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data6,
  )
  @FoxyFullField('Data6')
  final int data6;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData7,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data7,
  )
  @FoxyFullField('Data7')
  final int data7;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData8,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data8,
  )
  @FoxyFullField('Data8')
  final int data8;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData9,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data9,
  )
  @FoxyFullField('Data9')
  final int data9;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData10,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data10,
  )
  @FoxyFullField('Data10')
  final int data10;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData11,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data11,
  )
  @FoxyFullField('Data11')
  final int data11;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData12,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data12,
  )
  @FoxyFullField('Data12')
  final int data12;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData13,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data13,
  )
  @FoxyFullField('Data13')
  final int data13;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData14,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data14,
  )
  @FoxyFullField('Data14')
  final int data14;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData15,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data15,
  )
  @FoxyFullField('Data15')
  final int data15;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData16,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data16,
  )
  @FoxyFullField('Data16')
  final int data16;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData17,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data17,
  )
  @FoxyFullField('Data17')
  final int data17;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData18,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data18,
  )
  @FoxyFullField('Data18')
  final int data18;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData19,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data19,
  )
  @FoxyFullField('Data19')
  final int data19;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData20,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data20,
  )
  @FoxyFullField('Data20')
  final int data20;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData21,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data21,
  )
  @FoxyFullField('Data21')
  final int data21;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData22,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data22,
  )
  @FoxyFullField('Data22')
  final int data22;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataGameObjectTemplateData23,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data23,
  )
  @FoxyFullField('Data23')
  final int data23;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataCreatureTemplateAiName,
    description: FoxyConstMessages.metadataGameObjectTemplateAiNameDescription,
  )
  @FoxyFullField('AIName')
  final String aiName;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataCreatureTemplateScriptName,
    description:
        FoxyConstMessages.metadataGameObjectTemplateScriptNameDescription,
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateVerifiedBuild,
    description:
        FoxyConstMessages.metadataCreatureTemplateVerifiedBuildDescription,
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
  FoxyMessage get typeLabel =>
      GameObjectConstants.gameObjectTypeOptions[type] ??
      FoxyMessage.literal(type.toString());
}
