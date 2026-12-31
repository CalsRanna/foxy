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
    FoxyMetadataCreatureMessages.pickerType,
    values: GameObjectConstants.gameObjectTypeOptions,
  )
  @FoxyFullField('type')
  final int type;

  @FoxyFieldMeaning.reference(
    FoxyMetadataWorldMessages.gameObjectTemplateDisplayId,
    table: 'foxy.dbc_game_object_display_info',
    column: 'ID',
  )
  @FoxyFullField('displayId')
  final int displayId;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFieldMeaning.text(
    FoxyMetadataWorldMessages.gameObjectTemplateIconName,
    description:
        FoxyMetadataWorldMessages.gameObjectTemplateIconNameDescription,
  )
  @FoxyFullField('IconName')
  final String iconName;

  @FoxyFieldMeaning.text(
    FoxyMetadataWorldMessages.gameObjectTemplateCastBarCaption,
    description:
        FoxyMetadataWorldMessages.gameObjectTemplateCastBarCaptionDescription,
  )
  @FoxyFullField('castBarCaption')
  final String castBarCaption;

  @FoxyFullField('unk1')
  final String unk1;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataWorldMessages.gameObjectTemplateSize,
    description: FoxyMetadataWorldMessages.gameObjectTemplateSizeDescription,
  )
  @FoxyFullField('size')
  final double size;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData0,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data0,
  )
  @FoxyFullField('Data0')
  final int data0;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData1,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data1,
  )
  @FoxyFullField('Data1')
  final int data1;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData2,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data2,
  )
  @FoxyFullField('Data2')
  final int data2;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData3,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data3,
  )
  @FoxyFullField('Data3')
  final int data3;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData4,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data4,
  )
  @FoxyFullField('Data4')
  final int data4;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData5,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data5,
  )
  @FoxyFullField('Data5')
  final int data5;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData6,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data6,
  )
  @FoxyFullField('Data6')
  final int data6;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData7,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data7,
  )
  @FoxyFullField('Data7')
  final int data7;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData8,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data8,
  )
  @FoxyFullField('Data8')
  final int data8;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData9,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data9,
  )
  @FoxyFullField('Data9')
  final int data9;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData10,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data10,
  )
  @FoxyFullField('Data10')
  final int data10;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData11,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data11,
  )
  @FoxyFullField('Data11')
  final int data11;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData12,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data12,
  )
  @FoxyFullField('Data12')
  final int data12;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData13,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data13,
  )
  @FoxyFullField('Data13')
  final int data13;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData14,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data14,
  )
  @FoxyFullField('Data14')
  final int data14;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData15,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data15,
  )
  @FoxyFullField('Data15')
  final int data15;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData16,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data16,
  )
  @FoxyFullField('Data16')
  final int data16;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData17,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data17,
  )
  @FoxyFullField('Data17')
  final int data17;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData18,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data18,
  )
  @FoxyFullField('Data18')
  final int data18;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData19,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data19,
  )
  @FoxyFullField('Data19')
  final int data19;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData20,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data20,
  )
  @FoxyFullField('Data20')
  final int data20;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData21,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data21,
  )
  @FoxyFullField('Data21')
  final int data21;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData22,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data22,
  )
  @FoxyFullField('Data22')
  final int data22;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataWorldMessages.gameObjectTemplateData23,
    dependsOn: ['type'],
    branches: GameObjectFieldSemantics.data23,
  )
  @FoxyFullField('Data23')
  final int data23;

  @FoxyFieldMeaning.text(
    FoxyMetadataCreatureMessages.creatureTemplateAiName,
    description: FoxyMetadataWorldMessages.gameObjectTemplateAiNameDescription,
  )
  @FoxyFullField('AIName')
  final String aiName;

  @FoxyFieldMeaning.text(
    FoxyMetadataCreatureMessages.creatureTemplateScriptName,
    description:
        FoxyMetadataWorldMessages.gameObjectTemplateScriptNameDescription,
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureTemplateVerifiedBuild,
    description:
        FoxyMetadataCreatureMessages.creatureTemplateVerifiedBuildDescription,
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
