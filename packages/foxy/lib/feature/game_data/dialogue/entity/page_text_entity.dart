import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'page_text_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeText')
@FoxyFullEntity()
class PageTextEntity with _PageTextEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFullField('Text')
  final String text;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataDialogueMessages.pageTextNextPageId,
    table: 'page_text',
    column: 'ID',
  )
  @FoxyFullField('NextPageID')
  final int nextPageId;

  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const PageTextEntity({
    this.id = 0,
    this.text = '',
    this.nextPageId = 0,
    this.verifiedBuild = 0,
  });

  factory PageTextEntity.fromJson(Map<String, dynamic> json) =>
      _PageTextEntityMixin.fromJson(json);
}

extension BriefPageTextEntityDisplay on BriefPageTextEntity {
  String get displayText => localeText.isNotEmpty ? localeText : text;
}
