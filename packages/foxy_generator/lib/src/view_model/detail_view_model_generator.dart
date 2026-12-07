import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_generator/src/view_model/form_emitter.dart';
import 'package:foxy_generator/src/view_model/form_reader.dart';
import 'package:source_gen/source_gen.dart';

final class FoxyDetailViewModelGenerator
    extends GeneratorForAnnotation<FoxyDetailViewModel> {
  final FormEmitter emitter;
  final FormReader reader;

  const FoxyDetailViewModelGenerator({
    this.emitter = const FormEmitter(),
    this.reader = const FormReader(),
  }) : super(inPackage: 'foxy_annotation');

  @override
  TypeChecker get typeChecker => const TypeChecker.fromUrl(
    'package:foxy_annotation/src/view_model_annotations.dart#'
    'FoxyDetailViewModel',
  );

  @override
  Future<String> generateForAnnotatedElement(
    Element element,
    ConstantReader annotation,
    BuildStep buildStep,
  ) async {
    final model = await reader.read(element, annotation, buildStep);
    return emitter.emit(model);
  }
}
