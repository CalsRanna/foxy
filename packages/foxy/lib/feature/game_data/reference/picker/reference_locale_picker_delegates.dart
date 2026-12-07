import 'package:foxy/feature/game_data/reference/repository/char_title_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/mail_template_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/map_info_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

/// Locale picker delegates for the `reference` game-data domain.
class ReferenceLocalePickerDelegates {
  static final instance = ReferenceLocalePickerDelegates._();

  static DbcLocaleFieldEditorDelegate get dbcCharTitlesName =>
      instance._dbcCharTitlesName;

  static DbcLocaleFieldEditorDelegate get dbcCharTitlesName1 =>
      instance._dbcCharTitlesName1;

  static DbcLocaleFieldEditorDelegate get dbcMailTemplateBody =>
      instance._dbcMailTemplateBody;

  static DbcLocaleFieldEditorDelegate get dbcMailTemplateSubject =>
      instance._dbcMailTemplateSubject;

  static DbcLocaleFieldEditorDelegate get dbcMapMapDescription0 =>
      instance._dbcMapMapDescription0;

  static DbcLocaleFieldEditorDelegate get dbcMapMapDescription1 =>
      instance._dbcMapMapDescription1;

  static DbcLocaleFieldEditorDelegate get dbcMapMapName =>
      instance._dbcMapMapName;

  late final _dbcCharTitlesName = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.charTitlesName,
    () => GetIt.instance.get<CharTitleRepository>(),
    (repo, id, field) => repo.getCharTitleLocales(id, field),
    (repo, id, field, values) => repo.updateCharTitleLocales(id, field, values),
  );

  late final _dbcCharTitlesName1 = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.charTitlesName1,
    () => GetIt.instance.get<CharTitleRepository>(),
    (repo, id, field) => repo.getCharTitleLocales(id, field),
    (repo, id, field, values) => repo.updateCharTitleLocales(id, field, values),
  );

  late final _dbcMailTemplateBody = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.mailTemplateBody,
    () => GetIt.instance.get<MailTemplateRepository>(),
    (repo, id, field) => repo.getMailTemplateLocales(id, field),
    (repo, id, field, values) =>
        repo.updateMailTemplateLocales(id, field, values),
  );

  late final _dbcMailTemplateSubject =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.mailTemplateSubject,
        () => GetIt.instance.get<MailTemplateRepository>(),
        (repo, id, field) => repo.getMailTemplateLocales(id, field),
        (repo, id, field, values) =>
            repo.updateMailTemplateLocales(id, field, values),
      );

  late final _dbcMapMapDescription0 =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.mapMapDescription0,
        () => GetIt.instance.get<MapInfoRepository>(),
        (repo, id, field) => repo.getMapInfoLocales(id, field),
        (repo, id, field, values) =>
            repo.updateMapInfoLocales(id, field, values),
      );

  late final _dbcMapMapDescription1 =
      DbcLocaleFieldEditorDelegate.forRepository(
        DbcLocaleFields.mapMapDescription1,
        () => GetIt.instance.get<MapInfoRepository>(),
        (repo, id, field) => repo.getMapInfoLocales(id, field),
        (repo, id, field, values) =>
            repo.updateMapInfoLocales(id, field, values),
      );

  late final _dbcMapMapName = DbcLocaleFieldEditorDelegate.forRepository(
    DbcLocaleFields.mapMapName,
    () => GetIt.instance.get<MapInfoRepository>(),
    (repo, id, field) => repo.getMapInfoLocales(id, field),
    (repo, id, field, values) => repo.updateMapInfoLocales(id, field, values),
  );

  ReferenceLocalePickerDelegates._();
}
