import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

part 'spell_custom_attr_entity.g.dart';

/// Spell custom attributes

@FoxyBriefEntity()
@FoxyFullEntity()
class SpellCustomAttrEntity with _SpellCustomAttrEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuSpellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('spell_id', key: true)
  final int spellId;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellCustomAttrAttributes,
    flags: SpellFlags.spellCustomAttributeOptions,
  )
  @FoxyFullField('attributes')
  final int attributes;

  const SpellCustomAttrEntity({this.spellId = 0, this.attributes = 0});

  factory SpellCustomAttrEntity.fromJson(Map<String, dynamic> json) =>
      _SpellCustomAttrEntityMixin.fromJson(json);
}
