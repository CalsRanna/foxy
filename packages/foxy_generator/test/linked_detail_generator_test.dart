import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:test/test.dart';

import 'generator_test_support.dart';

void main() {
  test('Linked detail loads or creates by parent key and records the persisted key after save', () async {
    await testBuilder(
      foxyViewModelBuilder(BuilderOptions.empty),
      {
        formAnnotationAsset: formAnnotationSource,
        entityAnnotationAsset: entityAnnotationSource,
        repositoryAnnotationAsset: repositoryAnnotationSource,
        entityAsset: addonEntitySource,
        repositoryAsset: addonRepositorySource,
        viewModelAsset: linkedDetailViewModelSource.replaceFirst(
          'repository: AddonRepository,',
          "repository: AddonRepository, enums: {'comment'},",
        ),
      },
      outputs: {
        'foxy|lib/view_model/addon_linked_detail_view_model.foxy_view_model.g.part':
            decodedMatches(
              allOf(<Matcher>[
                contains("EnumFieldController<String>(fallback: '')"),
                contains('comment: commentController.collect(),'),
                isNot(contains('Future<void> destroy(')),
                contains(
                  "throw LinkNotLoadedException('link record not loaded');",
                ),
                contains('await _repository.storeAddon(candidate);'),
                contains(
                  'bool get canSave => !loading.value && entity.value != null;',
                ),
                contains("String get formTableName => 'foxy.addon';"),
                contains('if (linkSnapshot == null || !canSave)'),
                contains('entity.value = null;'),
                contains(
                  'originalKey == null && error is DuplicateKeyException',
                ),
                contains('await _repository.updateAddon('),
                contains('editingKey.value = candidate.entry;'),
                // Private: _refresh goes get-or-create (link key is the
                // primary key)
                contains('final existing = await _repository.getAddon('),
                contains('existing ?? await _repository.createAddon('),
                contains(
                  'editingKey.value = existing == null ? null : linkSnapshot;',
                ),
              ]),
            ),
      },
    );
  });

  test(
    'Linked detail generation rejects entities with composite keys',
    () async {
      final logs = <String>[];
      await testBuilder(
        foxyViewModelBuilder(BuilderOptions.empty),
        {
          formAnnotationAsset: formAnnotationSource,
          entityAnnotationAsset: entityAnnotationSource,
          repositoryAnnotationAsset: repositoryAnnotationSource,
          compositeEntityAsset: compositeEntitySource,
          compositeRepositoryAsset: compositeRepositorySource,
          compositeViewModelAsset: compositeViewModelSource,
        },
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(
        logs.any(
          (log) => log.contains(
            'is a composite-key entity; a Linked Detail skeleton '
            'cannot be generated',
          ),
        ),
        isTrue,
      );
    },
  );

  test('Linked detail requires a fixed parent key even with a handwritten create method', () async {
    final logs = <String>[];
    await testBuilder(
      foxyViewModelBuilder(BuilderOptions.empty),
      {
        formAnnotationAsset: formAnnotationSource,
        entityAnnotationAsset: entityAnnotationSource,
        repositoryAnnotationAsset: repositoryAnnotationSource,
        entityAsset: addonEntitySource,
        repositoryAsset: addonRepositorySource.replaceFirst(
          ", linkKey: ['entry']",
          '',
        ),
        viewModelAsset: linkedDetailViewModelSource,
      },
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );
    expect(
      logs.any((log) => log.contains('must declare the parent linkKey')),
      isTrue,
    );
  });

  test('Generation rejects more than one repository linkKey', () async {
    final logs = <String>[];
    await testBuilder(
      foxyViewModelBuilder(BuilderOptions.empty),
      {
        formAnnotationAsset: formAnnotationSource,
        entityAnnotationAsset: entityAnnotationSource,
        repositoryAnnotationAsset: repositoryAnnotationSource,
        entityAsset: addonEntitySource,
        repositoryAsset: addonRepositorySource.replaceFirst(
          "linkKey: ['entry']",
          "linkKey: ['entry', 'comment']",
        ),
        viewModelAsset: linkedDetailViewModelSource,
      },
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );
    expect(
      logs.any((log) => log.contains('supports only a single linkKey')),
      isTrue,
    );
  });

  test(
    'Generation rejects a linkKey that does not match the entity primary key',
    () async {
      final logs = <String>[];
      await testBuilder(
        foxyViewModelBuilder(BuilderOptions.empty),
        {
          formAnnotationAsset: formAnnotationSource,
          entityAnnotationAsset: entityAnnotationSource,
          repositoryAnnotationAsset: repositoryAnnotationSource,
          entityAsset: addonEntitySource,
          repositoryAsset: addonRepositorySource.replaceFirst(
            "linkKey: ['entry']",
            "linkKey: ['comment']",
          ),
          viewModelAsset: linkedDetailViewModelSource,
        },
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(
        logs.any(
          (log) => log.contains('must equal the entity primary key entry'),
        ),
        isTrue,
      );
    },
  );
}

const addonEntitySource = r'''
import 'package:foxy_annotation/src/entity_annotations.dart';

@FoxyFullEntity(table: 'foxy.addon')
class AddonEntity {
  @FoxyFullField('Entry', key: true)
  final int entry;

  @FoxyFullField('Comment')
  final String comment;

  const AddonEntity({this.entry = 0, this.comment = ''});
}
''';
const addonRepositorySource = r'''
import 'package:foxy/entity/addon_entity.dart';
import 'package:foxy_annotation/src/repository_annotations.dart';

part 'addon_repository.g.dart';

@FoxyRepository(entity: AddonEntity, linkKey: ['entry'])
class AddonRepository with _AddonRepositoryMixin {}
''';
const compositeEntityAsset = 'foxy|lib/entity/composite_entity.dart';
const compositeEntitySource = r'''
import 'package:foxy_annotation/src/entity_annotations.dart';

@FoxyFullEntity(table: 'foxy.composite')
class CompositeEntity {
  @FoxyFullField('Race', key: true)
  final int race;

  @FoxyFullField('Class', key: true)
  final int class_;

  const CompositeEntity({this.race = 0, this.class_ = 0});
}
''';
const compositeRepositoryAsset =
    'foxy|lib/repository/composite_repository.dart';
const compositeRepositorySource = r'''
import 'package:foxy/entity/composite_entity.dart';
import 'package:foxy_annotation/src/repository_annotations.dart';

part 'composite_repository.g.dart';

@FoxyRepository(entity: CompositeEntity)
class CompositeRepository with _CompositeRepositoryMixin {}
''';

const compositeViewModelAsset =
    'foxy|lib/view_model/composite_linked_detail_view_model.dart';
const compositeViewModelSource = r'''
import 'package:foxy/entity/composite_entity.dart';
import 'package:foxy_annotation/src/view_model_annotations.dart';
import 'package:foxy/repository/composite_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';

part 'composite_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel(
  entity: CompositeEntity,
  repository: CompositeRepository,
)
class CompositeLinkedDetailViewModel
    with FieldControllerMixin, _CompositeLinkedDetailViewModelMixin {}
''';
const entityAnnotationAsset = 'foxy_annotation|lib/src/entity_annotations.dart';

const entityAsset = 'foxy|lib/entity/addon_entity.dart';

const formAnnotationAsset =
    'foxy_annotation|lib/src/view_model_annotations.dart';

const linkedDetailViewModelSource = r'''
import 'package:foxy/entity/addon_entity.dart';
import 'package:foxy_annotation/src/view_model_annotations.dart';
import 'package:foxy/repository/addon_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';

part 'addon_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel(
  entity: AddonEntity,
  repository: AddonRepository,
)
class AddonLinkedDetailViewModel
    with FieldControllerMixin, _AddonLinkedDetailViewModelMixin {}
''';

const repositoryAnnotationAsset =
    'foxy_annotation|lib/src/repository_annotations.dart';

const repositoryAsset = 'foxy|lib/repository/addon_repository.dart';

const viewModelAsset =
    'foxy|lib/view_model/addon_linked_detail_view_model.dart';

final entityAnnotationSource = foxyAnnotationSource(
  'src/entity_annotations.dart',
);

/// Reads the real annotation source directly instead of keeping a
/// hand-copied duplicate in tests.
final formAnnotationSource = foxyAnnotationSource(
  'src/view_model_annotations.dart',
);

final repositoryAnnotationSource = foxyAnnotationSource(
  'src/repository_annotations.dart',
);
