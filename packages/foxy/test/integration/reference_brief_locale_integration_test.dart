@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/repository/char_title_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/mail_template_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/map_info_repository.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

import 'integration_mysql.dart';

void main() {
  final titles = CharTitleRepository();
  final mail = MailTemplateRepository();
  final maps = MapInfoRepository();

  setUpAll(() async {
    addTearDown(Database.instance.close);
    await connectIntegrationWorldDatabase([
      'create database if not exists ${Database.foxySchema}',
      '''create temporary table foxy.dbc_char_titles (
        ID int primary key, Name_lang_zhCN text, Name_lang_enUS text
      )''',
      """insert into foxy.dbc_char_titles values
        (1, '勇士', ''), (2, '', 'Hero_1'), (3, ' 骑士 ', 'Hero21'),
        (4, '', ''), (5, ' \t\n', 'Scout')""",
      '''create temporary table foxy.dbc_mail_template (
        ID int primary key, Subject_lang_zhCN text, Subject_lang_enUS text,
        Body_lang_zhCN text, Body_lang_enUS text
      )''',
      """insert into foxy.dbc_mail_template values
        (1, '奖励', '', '', 'Claim it'), (2, '', 'Letter', '你好', ''),
        (3, '邀请', 'Invitation', '请来', 'Join us'),
        (4, null, '', '', ' \t'), (5, ' ', 'News', null, ' News body ')""",
      '''create temporary table foxy.dbc_map (
        ID int primary key, MapName_lang_zhCN text, MapName_lang_enUS text,
        InstanceType int, PVP int
      )''',
      """insert into foxy.dbc_map values
        (0, '东部王国', '', 0, 0), (1, '', 'Kalimdor', 0, 1),
        (2, '卡利姆多副本', 'Kalimdor Dungeon', 1, 0), (3, null, null, 0, 0)""",
    ]);
  });

  test('title briefs prefer Chinese and keep exact ID filters', () async {
    final rows = await titles.getBriefCharTitles();
    expect(rows.map((row) => (row.id, row.nameLangZhCN)), [
      (1, '勇士'),
      (2, 'Hero_1'),
      (3, ' 骑士 '),
      (4, ''),
      (5, 'Scout'),
    ]);

    const mismatch = CharTitleFilter(id: 1, name: 'Hero');
    expect(await titles.countCharTitles(filter: mismatch), 0);
    expect(await titles.getBriefCharTitles(filter: mismatch), isEmpty);
  });

  test('mail subjects and bodies fall back independently', () async {
    final rows = await mail.getBriefMailTemplates();
    expect(rows.map((r) => (r.id, r.subjectLangZhCN, r.bodyLangZhCN)), [
      (1, '奖励', 'Claim it'),
      (2, 'Letter', '你好'),
      (3, '邀请', '请来'),
      (4, '', ''),
      (5, 'News', ' News body '),
    ]);
  });

  test('map briefs retain map zero, instance type and PVP', () async {
    final rows = await maps.getBriefMapInfos();
    expect(rows.map((r) => (r.id, r.mapNameLangZhCN, r.instanceType, r.pvp)), [
      (0, '东部王国', 0, 0),
      (1, 'Kalimdor', 0, 1),
      (2, '卡利姆多副本', 1, 0),
      (3, '', 0, 0),
    ]);
  });

  test('picker results and counts agree for both languages', () async {
    GetIt.instance
      ..registerSingleton(titles)
      ..registerSingleton(mail)
      ..registerSingleton(maps);
    addTearDown(() => GetIt.instance.reset());

    Future<void> check<T>(
      FoxyEntityPickerDelegate<T> picker,
      String text,
      List<int> ids,
    ) async {
      final values = FoxyEntityPickerValues(picker.filters, ['', text]);
      expect(await picker.count(values), ids.length);
      expect((await picker.fetch(1, values)).map(picker.idOf), ids);
    }

    await check(ReferenceEntityPickerDelegates.charTitle, 'Hero_1', [2]);
    await check(ReferenceEntityPickerDelegates.charTitle, '骑士', [3]);
    await check(ReferenceEntityPickerDelegates.mailTemplate, 'ett', [2]);
    await check(ReferenceEntityPickerDelegates.mailTemplate, '邀请', [3]);
    await check(ReferenceEntityPickerDelegates.mailTemplate, 'Claim', []);
    await check(ReferenceEntityPickerDelegates.map, 'Kalimdor', [1, 2]);
    await check(ReferenceEntityPickerDelegates.playerCreateMap, 'Kalimdor', [
      1,
    ]);
  });

  test('detail and export reads keep the original locale slots', () async {
    final title = (await titles.getCharTitle(2))!;
    expect((title.nameLangZhCN, title.nameLangEnUS), ('', 'Hero_1'));
    final letter = (await mail.getMailTemplate(1))!;
    expect((letter.bodyLangZhCN, letter.bodyLangEnUS), ('', 'Claim it'));
    final template = (await mail.getMailTemplates()).singleWhere(
      (r) => r.id == 2,
    );
    expect(
      (template.subjectLangZhCN, template.subjectLangEnUS),
      ('', 'Letter'),
    );
    final map = (await maps.getMapInfos()).singleWhere((r) => r.id == 1);
    expect((map.mapNameLangZhCN, map.mapNameLangEnUS), ('', 'Kalimdor'));
  });
}
