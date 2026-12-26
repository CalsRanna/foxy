import 'dart:async';

import 'package:build/build.dart';
import 'package:foxy_generator/src/semantics/semantics_emitter.dart';
import 'package:foxy_generator/src/semantics/semantics_reader.dart';
import 'package:source_gen/source_gen.dart';

/// Aggregates game data field meanings into a single shared registry.
final class FoxySemanticsGenerator implements Generator {
  static const _inputPath =
      'lib/feature/game_data/semantics/game_data_field_semantics.dart';

  const FoxySemanticsGenerator();

  @override
  FutureOr<String?> generate(LibraryReader library, BuildStep buildStep) async {
    if (buildStep.inputId.path != _inputPath) return null;
    final tables = await SemanticsReader(buildStep).read();
    if (tables.isEmpty) return null;
    return const SemanticsEmitter().emit(tables);
  }
}
