import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:test/test.dart';

import 'generator_test_support.dart';

void main() {
  test('Brief includes selected fields, reuses full-entity defaults, and excludes write APIs', () async {
    await testBuilder(
      foxyEntityBuilder(BuilderOptions.empty),
      sourceAsset(standardEntityAsset, standardEntitySource),
      outputs: {
        'foxy|lib/entity/codegen_sample_entity.foxy_entity.g.part':
            decodedMatches(
              allOf(<Matcher>[
                contains('final class BriefCodegenSampleEntity'),
                contains('final int id;'),
                contains('final double ratio;'),
                contains('final String name;'),
                isNot(contains('final bool enabled;')),
                contains('this.ratio = 100.0'),
                contains("(json['ID'] as num?)?.toInt() ?? 0"),
                contains('int get key => id;'),
                predicate<String>((source) {
                  // Brief sits first at top level and the private mixin
                  // last (Sort Members order); slice only the Brief class
                  // range.
                  final briefSource = source.substring(
                    source.indexOf('final class BriefCodegenSampleEntity'),
                    source.indexOf('mixin _CodegenSampleEntityMixin'),
                  );
                  return !briefSource.contains('copyWith') &&
                      !briefSource.contains('toJson');
                }, 'Brief excludes copyWith/toJson'),
              ]),
            ),
      },
    );
  });

  test(
    'A composite brief builds its typed key from full-entity metadata',
    () async {
      await testBuilder(
        foxyEntityBuilder(BuilderOptions.empty),
        sourceAsset(compositeEntityAsset, compositeEntitySource),
        outputs: {
          'foxy|lib/entity/codegen_relation_entity.foxy_entity.g.part':
              decodedMatches(
                allOf(<Matcher>[
                  contains('final class CodegenRelationKey'),
                  contains('CodegenRelationKey get key'),
                  contains('ownerId: ownerId'),
                  contains('locale: locale'),
                ]),
              ),
        },
      );
    },
  );

  test('Brief generation rejects a missing key field', () async {
    final source = compositeEntitySource.replaceFirst(
      '@FoxyBriefField()\n  @FoxyFullField(\'Locale\', key: true)',
      '@FoxyFullField(\'Locale\', key: true)',
    );
    final logs = <String>[];

    await testBuilder(
      foxyEntityBuilder(BuilderOptions.empty),
      sourceAsset(compositeEntityAsset, source),
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );
    expect(logContains(logs, 'is missing the full physical identity'), isTrue);
  });

  test('Named FoxyBriefField annotations on a class generate brief projection fields only', () async {
    final source = standardEntitySource.replaceFirst(
      '@FoxyBriefEntity()',
      "@FoxyBriefEntity()\n"
          "@FoxyBriefField.boolean('active')\n"
          "@FoxyBriefField.decimal('score')\n"
          "@FoxyBriefField.text('localeName')\n"
          "@FoxyBriefField.integer('quality', defaultValue: -1)",
    );

    await testBuilder(
      foxyEntityBuilder(BuilderOptions.empty),
      sourceAsset(standardEntityAsset, source),
      outputs: {
        'foxy|lib/entity/codegen_sample_entity.foxy_entity.g.part':
            decodedMatches(
              allOf(<Matcher>[
                contains('final bool active;'),
                contains('final double score;'),
                contains('final String localeName;'),
                contains('final int quality;'),
                contains('this.active = false'),
                contains('this.score = 0.0'),
                contains("this.localeName = ''"),
                contains('this.quality = -1'),
                contains(
                  "active: json['active'] == null\n"
                  "          ? false\n"
                  "          : (json['active'] == true || json['active'] == 1)",
                ),
                contains("(json['score'] as num?)?.toDouble() ?? 0.0"),
                contains("json['localeName']?.toString() ?? ''"),
                contains("(json['quality'] as num?)?.toInt() ?? -1"),
                predicate<String>((source) {
                  // The private mixin sits last at top level (Sort Members
                  // order); slice only the mixin range.
                  final fullSource = source.substring(
                    source.indexOf('mixin _CodegenSampleEntityMixin'),
                  );
                  return !fullSource.contains('active') &&
                      !fullSource.contains('score') &&
                      !fullSource.contains('localeName') &&
                      !fullSource.contains('quality');
                }, 'Projection fields must not enter the Full mixin'),
              ]),
            ),
      },
    );
  });

  test(
    'Generation rejects a brief projection field that duplicates a full field',
    () async {
      final source = standardEntitySource.replaceFirst(
        '@FoxyBriefEntity()',
        "@FoxyBriefEntity()\n@FoxyBriefField.text('name')",
      );
      final logs = <String>[];

      await testBuilder(
        foxyEntityBuilder(BuilderOptions.empty),
        sourceAsset(standardEntityAsset, source),
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(
        logContains(logs, 'declares Brief field name more than once'),
        isTrue,
      );
    },
  );
}
