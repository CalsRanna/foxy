import 'package:foxy_generator/src/repository/repository_filter_model.dart';
import 'package:foxy_generator/src/shared/dart_literal.dart';

final class RepositoryFilterEmitter {
  const RepositoryFilterEmitter();

  String emit(RepositoryFilterGenerationModel model) {
    final buffer = StringBuffer()..writeln('final class ${model.className} {');
    for (final field in model.fields) {
      buffer.writeln('  final ${field.dartType} ${field.name};');
    }
    buffer
      ..writeln()
      ..writeln('  const ${model.className}({');
    for (final field in model.fields) {
      buffer.writeln(
        '    this.${field.name} = '
        '${dartLiteral(field.defaultValue, asType: field.dartType)},',
      );
    }
    buffer
      ..writeln('  });')
      ..writeln()
      ..writeln(
        '  factory ${model.className}.fromJson(Map<String, dynamic> json) {',
      )
      ..writeln('    return ${model.className}(');
    for (final field in model.fields) {
      buffer.writeln('      ${field.name}: ${_fromJson(field)},');
    }
    buffer
      ..writeln('    );')
      ..writeln('  }')
      ..writeln()
      ..writeln('  ${model.className} copyWith({');
    for (final field in model.fields) {
      buffer.writeln('    ${field.dartType}? ${field.name},');
    }
    buffer
      ..writeln('  }) {')
      ..writeln('    return ${model.className}(');
    for (final field in model.fields) {
      buffer.writeln(
        '      ${field.name}: ${field.name} ?? this.${field.name},',
      );
    }
    buffer
      ..writeln('    );')
      ..writeln('  }')
      ..writeln()
      ..writeln('  Map<String, dynamic> toJson() {')
      ..writeln('    return {');
    for (final field in model.fields) {
      buffer.writeln("      '${field.name}': ${field.name},");
    }
    buffer
      ..writeln('    };')
      ..writeln('  }')
      ..writeln('}');
    return buffer.toString();
  }

  String _fromJson(RepositoryFilterFieldModel field) {
    final key = "'${field.name}'";
    final fallback = dartLiteral(field.defaultValue, asType: field.dartType);
    return switch (field.dartType) {
      'bool' => 'json[$key] as bool? ?? $fallback',
      'double' => '(json[$key] as num?)?.toDouble() ?? $fallback',
      'int' => '(json[$key] as num?)?.toInt() ?? $fallback',
      _ => 'json[$key]?.toString() ?? $fallback',
    };
  }
}
