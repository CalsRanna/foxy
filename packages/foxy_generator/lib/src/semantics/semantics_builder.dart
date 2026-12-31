import 'package:build/build.dart';
import 'package:dart_style/dart_style.dart';
import 'package:foxy_generator/src/semantics/semantics_emitter.dart';
import 'package:foxy_generator/src/semantics/semantics_model.dart';
import 'package:foxy_generator/src/semantics/semantics_reader.dart';

/// Aggregates `@FoxyFieldMeaning` annotations into one generated part per game
/// data domain next to the shared registry host.
final class FoxySemanticsBuilder implements Builder {
  static const inputPath =
      'lib/feature/game_data/semantics/game_data_field_semantics.dart';

  static const _hostFileName = 'game_data_field_semantics.dart';

  const FoxySemanticsBuilder();

  @override
  Map<String, List<String>> get buildExtensions => {
    '.dart': [for (final domain in semanticsDomains) '.$domain.g.dart'],
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    if (buildStep.inputId.path != inputPath) return;
    final domains = await SemanticsReader(buildStep).read();
    final formatter = DartFormatter(
      languageVersion: DartFormatter.latestLanguageVersion,
    );
    const emitter = SemanticsEmitter();
    for (final domain in semanticsDomains) {
      final outputId = AssetId(
        buildStep.inputId.package,
        buildStep.inputId.path.replaceFirst(
          RegExp(r'\.dart$'),
          '.$domain.g.dart',
        ),
      );
      final content =
          '// GENERATED CODE - DO NOT MODIFY BY HAND\n\n'
          "part of '$_hostFileName';\n\n"
          '${emitter.emitDomain(domain, domains[domain] ?? const {})}';
      await buildStep.writeAsString(outputId, formatter.format(content));
    }
  }
}
