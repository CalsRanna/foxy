import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'glyph_property_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('spellName')
@FoxyBriefField.text('localeSpellName')
@FoxyBriefField.text('spellDescription')
@FoxyBriefField.text('localeSpellDescription')
@FoxyBriefField.text('textureFilename')
@FoxyFullEntity(table: 'foxy.dbc_glyph_properties')
class GlyphPropertyEntity with _GlyphPropertyEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuSpellTitle,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellID')
  final int spellId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataGlyphPropertyGlyphSlotFlags,
    values: GlyphPropertyConstants.glyphPropertySlotTypeOptions,
  )
  @FoxyFullField('GlyphSlotFlags')
  final int glyphSlotFlags;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataGlyphPropertySpellIconId,
    table: 'foxy.dbc_spell_icon',
    column: 'ID',
  )
  @FoxyFullField('SpellIconID')
  final int spellIconId;

  const GlyphPropertyEntity({
    this.id = 0,
    this.spellId = 0,
    this.glyphSlotFlags = 0,
    this.spellIconId = 0,
  });

  factory GlyphPropertyEntity.fromJson(Map<String, dynamic> json) =>
      _GlyphPropertyEntityMixin.fromJson(json);
}

extension BriefGlyphPropertyEntityDisplay on BriefGlyphPropertyEntity {
  /// Display spell description: zhCN when available, enUS otherwise.
  String get displaySpellDescription => localeSpellDescription.isNotEmpty
      ? localeSpellDescription
      : spellDescription;

  /// Display spell name: zhCN when available, enUS otherwise.
  String get displaySpellName =>
      localeSpellName.isNotEmpty ? localeSpellName : spellName;
}
