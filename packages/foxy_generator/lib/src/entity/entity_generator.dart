import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_generator/src/entity/entity_emitter.dart';
import 'package:foxy_generator/src/entity/entity_reader.dart';
import 'package:source_gen/source_gen.dart';

final class FoxyEntityGenerator extends GeneratorForAnnotation<FoxyFullEntity> {
  final EntityReader reader;
  final EntityEmitter emitter;

  const FoxyEntityGenerator({
    this.reader = const EntityReader(),
    this.emitter = const EntityEmitter(),
  }) : super(inPackage: 'foxy_annotation');

  @override
  TypeChecker get typeChecker => const TypeChecker.fromUrl(
    'package:foxy_annotation/src/entity_annotations.dart#'
    'FoxyFullEntity',
  );

  @override
  Future<String> generateForAnnotatedElement(
    Element element,
    ConstantReader annotation,
    BuildStep buildStep,
  ) async {
    final model = await reader.read(element, annotation, buildStep);
    return emitter.emitEntityPart(model);
  }
}
