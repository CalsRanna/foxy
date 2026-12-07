import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:test/test.dart';

import 'generator_test_support.dart';

void main() {
  test('FoxyRepository resolves Entity and ListViewModel inside nested feature directories', () async {
    await testBuilder(
      foxyRepositoryBuilder(BuilderOptions.empty),
      {
        'foxy|lib/feature/game_data/creature/repository/nested_sample_repository.dart':
            '''
import 'package:foxy_annotation/src/repository_annotations.dart';
part 'nested_sample_repository.g.dart';

@FoxyRepository()
class NestedSampleRepository with _NestedSampleRepositoryMixin {}
''',
        'foxy|lib/feature/game_data/creature/entity/nested_sample_entity.dart':
            '''
import 'package:foxy_annotation/src/entity_annotations.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'foxy.nested_sample')
class NestedSampleEntity {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;
  @FoxyBriefField()
  @FoxyFullField('Name')
  final String name;
  const NestedSampleEntity({this.id = 0, this.name = ''});
}
''',
        'foxy|lib/feature/game_data/creature/view_model/nested_sample_list_view_model.dart':
            '''
import 'package:foxy_annotation/src/view_model_annotations.dart';

@FoxyListViewModel()
class NestedSampleListViewModel {}
''',
        'foxy_annotation|lib/src/repository_annotations.dart':
            foxyAnnotationSource('src/repository_annotations.dart'),
        'foxy_annotation|lib/src/entity_annotations.dart': foxyAnnotationSource(
          'src/entity_annotations.dart',
        ),
        'foxy_annotation|lib/src/view_model_annotations.dart':
            foxyAnnotationSource('src/view_model_annotations.dart'),
      },
      outputs: {
        'foxy|lib/feature/game_data/creature/repository/nested_sample_repository.foxy_repository.g.part':
            decodedMatches(
              allOf(<Matcher>[
                contains(
                  'mixin _NestedSampleRepositoryMixin on RepositoryMixin',
                ),
                contains('Future<int> countNestedSamples('),
                contains(
                  'Future<List<BriefNestedSampleEntity>> getBriefNestedSamples(',
                ),
              ]),
            ),
      },
    );
  });

  test('FoxyFeatureCatalogGenerator aggregates nested pages and per-domain locale picker delegates', () async {
    const catalogAsset = 'foxy|lib/app/catalog/foxy_feature_catalog.dart';
    await testBuilder(
      foxyFeatureCatalogBuilder(BuilderOptions.empty),
      {
        catalogAsset: '''
part 'foxy_feature_catalog.g.dart';
''',
        'foxy|lib/feature/game_data/creature/entity/creature_template_entity.dart':
            '''
@FoxyFullEntity(table: 'creature_template')
class CreatureTemplateEntity {}
''',
        'foxy|lib/feature/game_data/creature/entity/creature_template_locale_entity.dart':
            '''
@FoxyFullEntity(table: 'creature_template_locale')
class CreatureTemplateLocaleEntity {}
''',
        'foxy|lib/feature/game_data/creature/picker/creature_locale_picker_delegates.dart':
            '''
class CreatureLocalePickerDelegates {
  static Object get creatureTemplateName =>
      DatabaseLocaleEditorDelegate<CreatureTemplateLocaleEntity>();
}
''',
        'foxy|lib/feature/game_data/creature/view_model/creature_template_list_view_model.dart':
            '''
@FoxyListViewModel()
class CreatureTemplateListViewModel {}
''',
        'foxy|lib/feature/game_data/creature/page/creature_template/creature_template_list_page.dart':
            '''
class CreatureTemplateListPage extends StatefulWidget {}
class _CreatureTemplateListPageState extends State<CreatureTemplateListPage> {
  final viewModel = GetIt.instance.get<CreatureTemplateListViewModel>();
  void _navigateToDetail() {
    GetIt.instance.get<RouterFacade>().navigateToDetail(
      route: CreatureTemplateDetailRoute(),
      parentMenu: RouterMenu.creatureTemplate,
    );
  }
}
''',
      },
      isInput: (assetId) => assetId == catalogAsset,
      outputs: {
        'foxy|lib/app/catalog/foxy_feature_catalog.foxy_feature_catalog.g.part':
            decodedMatches(
              allOf(<Matcher>[
                contains("'creatureTemplate': FoxyFeatureModule("),
                contains("primaryTable: 'creature_template',"),
                contains("localeTable: 'creature_template_locale',"),
              ]),
            ),
      },
    );
  });
}
