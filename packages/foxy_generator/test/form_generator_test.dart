import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:foxy_generator/builder.dart';
import 'package:test/test.dart';

import 'generator_test_support.dart';

void main() {
  test('An explicit picker repository cannot back an editable form', () async {
    final logs = <String>[];
    await testBuilder(
      foxyViewModelBuilder(BuilderOptions.empty),
      _assets(_explicitRepositoryForm)
        ..[_repositoryAsset] = _pickerRepositorySource,
      outputs: {},
      onLog: (record) => logs.add(record.toString()),
    );
    expect(
      logContains(logs, 'SampleRepository is a picker-only repository'),
      isTrue,
    );
  });

  test('A same-named picker does not enable persistence', () async {
    await testBuilder(
      foxyViewModelBuilder(BuilderOptions.empty),
      _assets(_viewModelSource)..[_repositoryAsset] = _pickerRepositorySource,
      outputs: {
        _output: decodedMatches(
          allOf(contains('idController'), isNot(contains('_repository.'))),
        ),
      },
    );
  });

  test(
    'An explicit hand-written repository still enables persistence',
    () async {
      await testBuilder(
        foxyViewModelBuilder(BuilderOptions.empty),
        _assets(_explicitRepositoryForm)
          ..[_repositoryAsset] = 'class SampleRepository {}',
        outputs: {
          _output: decodedMatches(
            contains('_repository.storeSample(candidate)'),
          ),
        },
      );
    },
  );

  for (final (declaration, intFallback, stringFallback) in [
    ("{'id': 7, 'name': 'unknown'}", '7', "'unknown'"),
    ("{'id', 'name'}", '0', "''"),
  ]) {
    test(
      'enums $declaration generates a controller with the expected type and fallback',
      () async {
        await testBuilder(
          foxyViewModelBuilder(BuilderOptions.empty),
          _assets(
            _viewModelSource.replaceFirst(
              '@FoxyDetailViewModel()',
              '@FoxyDetailViewModel(enums: $declaration)',
            ),
          ),
          outputs: {
            _output: decodedMatches(
              allOf(<Matcher>[
                contains('EnumFieldController<int>(fallback: $intFallback)'),
                contains(
                  'EnumFieldController<String>(fallback: $stringFallback)',
                ),
                contains('idController.init(sample.id);'),
                contains('nameController.init(sample.name);'),
                contains('id: idController.collect(),'),
                contains('name: nameController.collect(),'),
              ]),
            ),
          },
        );
      },
    );
  }

  test(
    'Nullable strings use plain text controllers and keep empty values',
    () async {
      await testBuilder(
        foxyViewModelBuilder(BuilderOptions.empty),
        _assets(_viewModelSource),
        outputs: {
          _output: decodedMatches(
            allOf(<Matcher>[
              contains(
                'noteController = registerController(StringFieldController())',
              ),
              contains("noteController.init(sample.note ?? '');"),
              contains("noteText.isEmpty && entity.value?.note != ''"),
              contains(
                'bool get canSave => !loading.value && entity.value != null;',
              ),
              contains("String get formTableName => 'sample';"),
              contains('if (!canSave)'),
              contains('entity.value = null;'),
              contains('name: nameController.collect(),'),
            ]),
          ),
        },
      );
    },
  );

  test(
    'Boolean fields generate enum controllers and preserve 0 and 1 conversion',
    () async {
      await testBuilder(
        foxyViewModelBuilder(BuilderOptions.empty),
        _assets(_viewModelSource),
        outputs: {
          _output: decodedMatches(
            allOf(<Matcher>[
              contains('EnumFieldController<int>(fallback: 0)'),
              contains('enabledController.init(sample.enabled ? 1 : 0);'),
              contains('enabled: enabledController.collect() == 1,'),
            ]),
          ),
        },
      );
    },
  );

  for (final (declaration, message) in [
    (
      "enums: {'id': 'wrong type'}",
      'The enums fallback type must match the field type',
    ),
    ("enums: {'id'}, flags: {'id'}", 'appear in both enums and flags'),
  ]) {
    test('Rejects an invalid enum declaration $declaration', () async {
      final logs = <String>[];
      await testBuilder(
        foxyViewModelBuilder(BuilderOptions.empty),
        _assets(
          _viewModelSource.replaceFirst(
            '@FoxyDetailViewModel()',
            '@FoxyDetailViewModel($declaration)',
          ),
        ),
        outputs: {},
        onLog: (record) => logs.add(record.toString()),
      );
      expect(logContains(logs, message), isTrue);
    });
  }

  test('A key excluded from the form is synchronized on the entity without referencing a missing controller', () async {
    await testBuilder(
      foxyViewModelBuilder(BuilderOptions.empty),
      _assets(
        _viewModelSource.replaceFirst(
          '@FoxyDetailViewModel()',
          "@FoxyDetailViewModel(exclude: {'id'})",
        ),
      ),
      outputs: {
        _output: decodedMatches(
          allOf(<Matcher>[
            contains('candidate = candidate.copyWith(id: storedKey);'),
            contains('EntityWrittenEvent.capture(() async {'),
            contains('EntityWrittenEvent.publish('),
            isNot(contains('idController')),
          ]),
        ),
      },
    );
  });
}

const _entitySource = r'''
import 'package:foxy_annotation/src/entity_annotations.dart';

@FoxyFullEntity()
class SampleEntity {
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyFullField('Name')
  final String name;

  @FoxyFullField('Enabled')
  final bool enabled;

  @FoxyFullField('Note')
  final String? note;

  const SampleEntity({this.id = 0, this.name = '', this.enabled = false, this.note});
}
''';

const _output =
    'foxy|lib/view_model/sample_detail_view_model.foxy_view_model.g.part';

const _repositoryAsset = 'foxy|lib/repository/sample_repository.dart';

const _repositorySource = r'''
import 'package:foxy_annotation/src/repository_annotations.dart';

@FoxyRepository()
class SampleRepository {}
''';

const _viewModelSource = r'''
import 'package:foxy_annotation/src/view_model_annotations.dart';
import 'package:foxy/view_model/form/field_controller.dart';

part 'sample_detail_view_model.g.dart';

@FoxyDetailViewModel()
class SampleDetailViewModel
    with FieldControllerMixin, _SampleDetailViewModelMixin {}
''';

final _explicitRepositoryForm =
    "import 'package:foxy/repository/sample_repository.dart';\n"
    "${_viewModelSource.replaceFirst('@FoxyDetailViewModel()', '@FoxyDetailViewModel(repository: SampleRepository)')}";

final _pickerRepositorySource = _repositorySource.replaceFirst(
  '@FoxyRepository()',
  '@FoxyRepository.picker()',
);

Map<String, String> _assets(String viewModel) => {
  'foxy_annotation|lib/src/entity_annotations.dart': foxyAnnotationSource(
    'src/entity_annotations.dart',
  ),
  'foxy_annotation|lib/src/view_model_annotations.dart': foxyAnnotationSource(
    'src/view_model_annotations.dart',
  ),
  'foxy_annotation|lib/src/repository_annotations.dart': foxyAnnotationSource(
    'src/repository_annotations.dart',
  ),
  'foxy|lib/entity/sample_entity.dart': _entitySource,
  _repositoryAsset: _repositorySource,
  'foxy|lib/view_model/sample_detail_view_model.dart': viewModel,
};
