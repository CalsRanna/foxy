import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'gem_property_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('enchantName')
@FoxyBriefField.text('localeEnchantName')
@FoxyFullEntity(table: 'foxy.dbc_gem_properties')
class GemPropertyEntity with _GemPropertyEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuSpellItemEnchantmentTitle,
    table: 'foxy.dbc_spell_item_enchantment',
    column: 'ID',
  )
  @FoxyFullField('Enchant_ID')
  final int enchantId;

  @FoxyBriefField()
  @FoxyFullField('Maxcount_inv')
  final int maxCountInv;

  @FoxyBriefField()
  @FoxyFullField('Maxcount_item')
  final int maxCountItem;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataGemPropertyType,
    values: GemPropertyConstants.gemPropertyColorOptions,
  )
  @FoxyFullField('Type')
  final int type;

  const GemPropertyEntity({
    this.id = 0,
    this.enchantId = 0,
    this.maxCountInv = 0,
    this.maxCountItem = 0,
    this.type = 0,
  });

  factory GemPropertyEntity.fromJson(Map<String, dynamic> json) =>
      _GemPropertyEntityMixin.fromJson(json);
}

extension BriefGemPropertyEntityDisplay on BriefGemPropertyEntity {
  /// Display enchant name: zhCN when available, enUS otherwise.
  String get displayEnchantName =>
      localeEnchantName.isNotEmpty ? localeEnchantName : enchantName;
}
