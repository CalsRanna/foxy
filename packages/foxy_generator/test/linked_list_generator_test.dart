import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:test/test.dart';

import 'generator_test_support.dart';

void main() {
  test('Linked lists pass the parent key to queries and creation and edit by composite key', () async {
    await testBuilder(
      foxyViewModelBuilder(BuilderOptions.empty),
      {
        formAnnotationAsset: formAnnotationSource,
        entityAnnotationAsset: entityAnnotationSource,
        repositoryAnnotationAsset: repositoryAnnotationSource,
        entityAsset: childEntitySource,
        repositoryAsset: childRepositorySource,
        viewModelAsset: editorViewModelSource.replaceFirst(
          'repository: ChildItemRepository,',
          "repository: ChildItemRepository, enums: {'childId': 7},",
        ),
      },
      outputs: {
        'foxy|lib/view_model/child_item_editor_view_model.foxy_view_model.g.part':
            decodedMatches(
              allOf(<Matcher>[
                contains('EnumFieldController<int>(fallback: 7)'),
                contains('childId: childIdController.collect(),'),
                contains('final editingKey = signal<ChildItemKey?>(null);'),
                contains('final queryVersion = signal(0);'),
                contains('queryVersion.value++;'),
                contains('items.value = [];'),
                contains('total.value = 0;'),
                contains('Future<void> copy(ChildItemKey key) =>'),
                contains("String get formTableName => 'foxy.child';"),
                contains('await _repository.copyChildItem(key);'),
                contains('sourceKey: _repository.activityKey(key)'),
                contains('await _repository.createChildItem(link);'),
                contains('Future<void> destroy(ChildItemKey key) =>'),
                contains('Future<void> edit(ChildItemKey key) async {'),
                contains('_applyCandidate(ChildItemEntity(parentId: link));'),
                contains('await _repository.countChildItems(link);'),
                contains('await _repository.getBriefChildItems('),
                contains('max(1, (count / _repository.kPageSize).ceil())'),
              ]),
            ),
      },
    );
  });

  test(
    'Generation rejects an editor skeleton when the repository has no linkKey',
    () async {
      final repository = childRepositorySource.replaceFirst(
        ", linkKey: ['parentId']",
        '',
      );
      final logs = <String>[];
      await testBuilder(
        foxyViewModelBuilder(BuilderOptions.empty),
        {
          formAnnotationAsset: formAnnotationSource,
          entityAnnotationAsset: entityAnnotationSource,
          repositoryAnnotationAsset: repositoryAnnotationSource,
          entityAsset: childEntitySource,
          repositoryAsset: repository,
          viewModelAsset: editorViewModelSource,
        },
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(
        logs.any((log) => log.contains('must declare exactly one linkKey')),
        isTrue,
      );
    },
  );
}

const childEntitySource = r'''
import 'package:foxy_annotation/src/entity_annotations.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'foxy.child')
class ChildItemEntity {
  @FoxyBriefField()
  @FoxyFullField('ParentID', key: true)
  final int parentId;

  @FoxyBriefField()
  @FoxyFullField('ChildItemID', key: true)
  final int childId;

  const ChildItemEntity({this.parentId = 0, this.childId = 0});
}
''';
const childRepositorySource = r'''
import 'package:foxy/entity/child_item_entity.dart';
import 'package:foxy_annotation/src/repository_annotations.dart';

part 'child_item_repository.g.dart';

@FoxyRepository(entity: ChildItemEntity, linkKey: ['parentId'])
class ChildItemRepository with _ChildItemRepositoryMixin {}
''';
const editorViewModelSource = r'''
import 'package:foxy/entity/child_item_entity.dart';
import 'package:foxy_annotation/src/view_model_annotations.dart';
import 'package:foxy/repository/child_item_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';

part 'child_item_editor_view_model.g.dart';

@FoxyLinkedListViewModel(
  entity: ChildItemEntity,
  repository: ChildItemRepository,
)
class ChildItemEditorViewModel
    with FieldControllerMixin, _ChildItemEditorViewModelMixin {}
''';
const entityAnnotationAsset = 'foxy_annotation|lib/src/entity_annotations.dart';
const entityAsset = 'foxy|lib/entity/child_item_entity.dart';
const formAnnotationAsset =
    'foxy_annotation|lib/src/view_model_annotations.dart';

const repositoryAnnotationAsset =
    'foxy_annotation|lib/src/repository_annotations.dart';

const repositoryAsset = 'foxy|lib/repository/child_item_repository.dart';

const viewModelAsset = 'foxy|lib/view_model/child_item_editor_view_model.dart';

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
