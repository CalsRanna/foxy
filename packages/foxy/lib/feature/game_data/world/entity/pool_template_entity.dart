import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'pool_template_entity.g.dart';

/// Spawn pool definition (`pool_template`).
@FoxyBriefEntity()
@FoxyFullEntity(table: 'pool_template')
class PoolTemplateEntity with _PoolTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataWorldMessages.poolTemplateMaxLimit,
    specialValues: {
      0: FoxyMetadataWorldMessages.poolTemplateMaxLimitSpecialValues,
    },
    description: FoxyMetadataWorldMessages.poolTemplateMaxLimitDescription,
  )
  @FoxyFullField('max_limit')
  final int maxLimit;

  @FoxyBriefField()
  @FoxyFullField('description')
  final String description;

  const PoolTemplateEntity({
    this.entry = 0,
    this.maxLimit = 1,
    this.description = '',
  });

  factory PoolTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _PoolTemplateEntityMixin.fromJson(json);
}
