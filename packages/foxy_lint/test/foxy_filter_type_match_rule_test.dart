// ignore_for_file: non_constant_identifier_names

import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:foxy_lint/src/rules/foxy_filter_type_match.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(FoxyFilterTypeMatchRuleTest);
  });
}

const _stubs = r'''
enum FoxyFilterType { boolean, decimal, integer, text }

class FoxyFilter {
  final String? column;
  final Object defaultValue;
  final String name;
  final FoxyFilterType type;

  const FoxyFilter.boolean(this.name, {this.defaultValue = false, this.column})
    : type = FoxyFilterType.boolean;
  const FoxyFilter.decimal(this.name, {this.defaultValue = 0.0, this.column})
    : type = FoxyFilterType.decimal;
  const FoxyFilter.integer(this.name, {this.defaultValue = 0, this.column})
    : type = FoxyFilterType.integer;
  const FoxyFilter.text(this.name, {this.defaultValue = '', this.column})
    : type = FoxyFilterType.text;
}

class FoxyRepository {
  final Type? entity;
  const FoxyRepository({this.entity});
}

class FoxyFullField {
  final String name;
  final bool key;
  const FoxyFullField(this.name, {this.key = false});
}

class SampleEntity {
  @FoxyFullField('ID', key: true)
  final int id;
  @FoxyFullField('Name_lang_zhCN')
  final String name;
  @FoxyFullField('Chance')
  final double chance;
  @FoxyFullField('Enabled')
  final bool enabled;

  const SampleEntity({
    this.id = 0,
    this.name = '',
    this.chance = 0,
    this.enabled = false,
  });
}
''';

@reflectiveTest
class FoxyFilterTypeMatchRuleTest extends AnalysisRuleTest {
  @override
  String get testFileName => 'sample_repository.dart';

  @override
  void setUp() {
    rule = FoxyFilterTypeMatch();
    super.setUp();
  }

  void test_decimalFilterOnIntColumn_reports() async {
    const annotation = "@FoxyFilter.decimal('id')";
    final source =
        '''
$_stubs
@FoxyRepository()
$annotation
class SampleRepository {}
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf(annotation),
        annotation.length,
        messageContainsAll: ['must target a column of type double', 'int'],
      ),
    ]);
  }

  void test_entityInImportedLibrary_resolves() async {
    newFile('$testPackageLibPath/imported_entity.dart', r'''
class FoxyFullField {
  final String name;
  const FoxyFullField(this.name);
}

class ImportedEntity {
  @FoxyFullField('Name_lang_zhCN')
  final String name;
  const ImportedEntity({this.name = ''});
}
''');
    await assertNoDiagnostics(r'''
import 'imported_entity.dart';

enum FoxyFilterType { boolean, decimal, integer, text }

class FoxyFilter {
  final String? column;
  final Object defaultValue;
  final String name;
  final FoxyFilterType type;
  const FoxyFilter.text(this.name, {this.defaultValue = '', this.column})
    : type = FoxyFilterType.text;
}

class FoxyRepository {
  const FoxyRepository();
}

@FoxyRepository()
@FoxyFilter.text('name')
class ImportedRepository {
  final ImportedEntity? entity = null;
}
''');
  }

  void test_explicitEntity_reportsAgainstThatEntity() async {
    const annotation = "@FoxyFilter.text('id')";
    final source =
        '''
$_stubs
class OtherEntity {
  @FoxyFullField('ID')
  final int id;
  const OtherEntity({this.id = 0});
}

@FoxyRepository(entity: OtherEntity)
$annotation
class SampleRepository {}
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf(annotation),
        annotation.length,
        messageContainsAll: ['int'],
      ),
    ]);
  }

  void test_explicitUnresolvedAlias_shadowsEntityField_doesNotReport() async {
    await assertNoDiagnostics('''
$_stubs
@FoxyRepository()
@FoxyFilter.text('id', column: 'other.id')
class SampleRepository {}
''');
  }

  void test_integerFilterOnStringColumn_reports() async {
    const annotation = "@FoxyFilter.integer('name', column: 'Name_lang_zhCN')";
    final source =
        '''
$_stubs
@FoxyRepository()
$annotation
class SampleRepository {}
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf(annotation),
        annotation.length,
        messageContainsAll: ['must target a column of type int', 'String'],
      ),
    ]);
  }

  void test_matchingTypes_doesNotReport() async {
    await assertNoDiagnostics('''
$_stubs
@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('name', column: 'Name_lang_zhCN')
@FoxyFilter.decimal('chance')
@FoxyFilter.boolean('enabled')
class SampleRepository {}
''');
  }

  void test_textFilterOnIntColumn_reports() async {
    const annotation = "@FoxyFilter.text('id')";
    final source =
        '''
$_stubs
@FoxyRepository()
$annotation
class SampleRepository {}
''';
    await assertDiagnostics(source, [
      lint(
        source.indexOf(annotation),
        annotation.length,
        messageContainsAll: ['must target a column of type String', 'int'],
      ),
    ]);
  }

  void test_unresolvedAliasColumn_doesNotReport() async {
    await assertNoDiagnostics('''
$_stubs
@FoxyRepository()
@FoxyFilter.text('name', column: 'it.name')
class SampleRepository {}
''');
  }
}
