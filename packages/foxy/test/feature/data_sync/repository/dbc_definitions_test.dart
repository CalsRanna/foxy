import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/data_sync/repository/dbc_export_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

import '../../../contract/database_editing/recording_driver.dart';

void main() {
  test('DBC definitions have unique table and file names', () {
    final tableNames = DbcDefinitions.all
        .map((definition) => definition.tableName)
        .toSet();
    final fileNames = DbcDefinitions.all
        .map((definition) => definition.fileName.toLowerCase())
        .toSet();

    expect(tableNames, hasLength(DbcDefinitions.all.length));
    expect(fileNames, hasLength(DbcDefinitions.all.length));
    expect(DbcDefinitions.byTable, hasLength(DbcDefinitions.all.length));
    expect(DbcDefinitions.byFileName, hasLength(DbcDefinitions.all.length));
  });

  test('DBC definitions can be found by table name or file name', () {
    final spell = DbcDefinitions.byTable['dbc_spell'];

    expect(spell, isNotNull);
    expect(spell!.fileName, 'Spell.dbc');
    expect(DbcDefinitions.byFileName['spell.dbc'], same(spell));
    expect(spell.qualifiedTableName, 'foxy.dbc_spell');
    expect(
      DbcDefinitions.byTable['dbc_spell_cast_times']?.fileName,
      'SpellCastTimes.dbc',
    );
    expect(DbcDefinitions.byTable['dbc_emotes']?.fileName, 'Emotes.dbc');
    expect(
      DbcDefinitions.byTable['dbc_emotes_text_data']?.fileName,
      'EmotesTextData.dbc',
    );
    expect(DbcDefinitions.byTable['dbc_item']?.fileName, 'Item.dbc');
    expect(DbcDefinitions.byTable['dbc_skill_line']?.fileName, 'SkillLine.dbc');
    expect(
      DbcDefinitions.byTable['dbc_mail_template']?.fileName,
      'MailTemplate.dbc',
    );
    expect(
      DbcDefinitions.byTable['dbc_sound_provider_preferences']?.fileName,
      'SoundProviderPreferences.dbc',
    );
    expect(
      DbcDefinitions.byTable['dbc_sound_ambience']?.fileName,
      'SoundAmbience.dbc',
    );
    expect(DbcDefinitions.byTable['dbc_zone_music']?.fileName, 'ZoneMusic.dbc');
    expect(
      DbcDefinitions.byTable['dbc_zone_intro_music_table']?.fileName,
      'ZoneIntroMusicTable.dbc',
    );
    expect(
      DbcDefinitions.byTable['dbc_liquid_type']?.fileName,
      'LiquidType.dbc',
    );
    expect(DbcDefinitions.byTable['dbc_light']?.fileName, 'Light.dbc');
  });

  test('Every DBC definition includes an ID field', () {
    for (final definition in DbcDefinitions.all) {
      expect(
        definition.schema.fields.any((field) => field.name == 'ID'),
        isTrue,
        reason: definition.fileName,
      );
    }
  });

  test('Each export count queries only the qualified DBC table', () async {
    final driver = _CountDriver();
    final repository = _TestDbcExportRepository(Laconic(driver));

    for (final definition in DbcDefinitions.all) {
      expect(await repository.countRows(definition.tableName), 17);
    }
    expect(driver.queries, [
      for (final definition in DbcDefinitions.all)
        'select count(*) as aggregate from ${definition.qualifiedTableName}',
    ]);
  });

  test('Every DBC definition has a nonempty schema and format', () {
    for (final definition in DbcDefinitions.all) {
      expect(
        definition.schema.fields,
        isNotEmpty,
        reason: definition.tableName,
      );
      expect(
        definition.schema.format,
        isNotEmpty,
        reason: definition.tableName,
      );
      expect(definition.schema.name, isNotEmpty, reason: definition.tableName);
    }
  });

  test('An unknown export table fails before querying the database', () async {
    final driver = _CountDriver();
    final repository = _TestDbcExportRepository(Laconic(driver));

    await expectLater(
      repository.countRows('dbc_not_registered_table'),
      throwsA(
        isA<StateError>().having(
          (error) => error.message,
          'message',
          contains('unregistered DBC export table'),
        ),
      ),
    );
    expect(driver.queries, isEmpty);
  });
}

class _CountDriver extends RecordingDriver {
  final queries = <String>[];

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    queries.add(sql.toLowerCase().replaceAll('`', ''));
    return [
      LaconicResult.fromMap({'aggregate': 17}),
    ];
  }
}

class _TestDbcExportRepository extends DbcExportRepository {
  @override
  final Laconic laconic;

  _TestDbcExportRepository(this.laconic);
}
