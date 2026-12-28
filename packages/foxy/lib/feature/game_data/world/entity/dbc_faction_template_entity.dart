import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

part 'dbc_faction_template_entity.g.dart';

/// DBC faction template, maps to the `foxy.dbc_faction_template` table.

@FoxyBriefEntity()
@FoxyBriefField.text('factionNameZhCN')
@FoxyBriefField.text('factionNameEnUS')
@FoxyFullEntity(table: 'foxy.dbc_faction_template')
class DbcFactionTemplateEntity with _DbcFactionTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuDbcFactionTitle,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('Faction')
  final int faction;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataDbcFactionTemplateFlags,
    flags: FactionConstants.factionTemplateFlags,
  )
  @FoxyFullField('Flags')
  final int flags;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataDbcFactionTemplateFactionGroup,
    flags: FactionConstants.factionMasks,
  )
  @FoxyFullField('FactionGroup')
  final int factionGroup;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataDbcFactionTemplateFriendGroup,
    flags: FactionConstants.factionMasks,
  )
  @FoxyFullField('FriendGroup')
  final int friendGroup;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataDbcFactionTemplateEnemyGroup,
    flags: FactionConstants.factionMasks,
  )
  @FoxyFullField('EnemyGroup')
  final int enemyGroup;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataDbcFactionTemplateEnemies0,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('Enemies0')
  final int enemies0;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataDbcFactionTemplateEnemies1,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('Enemies1')
  final int enemies1;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataDbcFactionTemplateEnemies2,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('Enemies2')
  final int enemies2;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataDbcFactionTemplateEnemies3,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('Enemies3')
  final int enemies3;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataDbcFactionTemplateFriend0,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('Friend0')
  final int friend0;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataDbcFactionTemplateFriend1,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('Friend1')
  final int friend1;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataDbcFactionTemplateFriend2,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('Friend2')
  final int friend2;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataDbcFactionTemplateFriend3,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('Friend3')
  final int friend3;

  const DbcFactionTemplateEntity({
    this.id = 0,
    this.faction = 0,
    this.flags = 0,
    this.factionGroup = 0,
    this.friendGroup = 0,
    this.enemyGroup = 0,
    this.enemies0 = 0,
    this.enemies1 = 0,
    this.enemies2 = 0,
    this.enemies3 = 0,
    this.friend0 = 0,
    this.friend1 = 0,
    this.friend2 = 0,
    this.friend3 = 0,
  });

  factory DbcFactionTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _DbcFactionTemplateEntityMixin.fromJson(json);
}

extension BriefDbcFactionTemplateEntityDisplay
    on BriefDbcFactionTemplateEntity {
  String get displayName =>
      factionNameZhCN.isNotEmpty ? factionNameZhCN : factionNameEnUS;
}
