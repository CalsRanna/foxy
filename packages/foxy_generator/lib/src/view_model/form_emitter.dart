import 'package:foxy_generator/src/shared/dart_literal.dart';
import 'package:foxy_generator/src/shared/naming.dart';
import 'package:foxy_generator/src/view_model/form_model.dart';
import 'package:source_gen/source_gen.dart';

final class FormEmitter {
  const FormEmitter();

  /// Controller identifier: `class_` → `class` (reserved-word escape);
  /// everything else stays as-is.
  String controllerName(FormFieldModel field) {
    final name = field.dartName;
    return name.endsWith('_') ? name.substring(0, name.length - 1) : name;
  }

  /// Member order follows the "Sort Members" rule: fields (repository →
  /// state signals → controllers, in original order) first, public methods
  /// by name (dispose → initSignals → persist), private methods by name
  /// (_afterApplyCandidate → _applyCandidate → _collectCandidate →
  /// _logActivity).
  String emit(FormGenerationModel model) {
    final buffer = StringBuffer()
      ..writeln('mixin ${model.mixinName} on FieldControllerMixin {')
      ..write(emitBody(model))
      ..writeln('}');
    return buffer.toString();
  }

  /// The mixin body only — everything between the `mixin ... {` declaration
  /// and its closing brace, without the wrapper.
  ///
  /// Linked List/Detail emitters splice this into their own mixin
  /// declaration; emitting the body structurally (instead of extracting it
  /// from [emit]'s output by brace positions) keeps the two emitters
  /// robust to shape changes in the form output.
  String emitBody(FormGenerationModel model, {bool emitTableName = true}) {
    final buffer = StringBuffer();
    if (model.skeletonEnabled) {
      _emitSkeletonFields(buffer, model);
    }
    for (final field in model.fields) {
      // Editors without the generated entity signal still need the original
      // value to distinguish an untouched empty string from a cleared field.
      if (!model.skeletonEnabled && field.dartType == 'String?') {
        buffer.writeln('  String? _${controllerName(field)}Original;');
      }
      buffer.writeln(_controllerDeclaration(field));
    }
    if (model.skeletonEnabled) {
      buffer.writeln();
      buffer
        ..writeln('  @override')
        ..writeln(
          '  bool get canSave => !loading.value && entity.value != null;',
        );
      if (emitTableName) {
        buffer
          ..writeln()
          ..writeln('  @override')
          ..writeln(
            '  String get formTableName => ${dartStringLiteral(model.table)};',
          );
      }
      buffer.writeln();
      _emitDispose(buffer, model);
      buffer.writeln();
      _emitInitSignals(buffer, model);
      buffer.writeln();
      _emitPersist(buffer, model);
    } else if (emitTableName) {
      buffer
        ..writeln()
        ..writeln('  @override')
        ..writeln(
          '  String get formTableName => ${dartStringLiteral(model.table)};',
        );
    }
    buffer.writeln();
    _emitAfterApply(buffer, model);
    buffer.writeln();
    _emitApply(buffer, model);
    buffer.writeln();
    _emitCollect(buffer, model);
    // The activity-log hook is emitted even with the skeleton disabled:
    // hand-written persist overrides still call `_logActivity`. Linked
    // emitters turn it off (they emit their own `(action, key)` hook).
    if (model.emitLogActivity) {
      buffer.writeln();
      _emitLogActivity(buffer, model);
    }
    return buffer.toString();
  }

  /// Aligned with hand-written style: the `EnumFieldController` family
  /// uses the multi-line form, everything else single-line.
  String _controllerDeclaration(FormFieldModel field) {
    final controller = controllerName(field);
    final expression = switch ((field.kind, field.dartType)) {
      (FormFieldKind.enumValue, _) => _enumExpression(field),
      (FormFieldKind.flag, _) => 'FlagFieldController()',
      (FormFieldKind.group, _) => 'IntFieldControllerGroup()',
      (FormFieldKind.plain, 'int') => 'IntFieldController()',
      (FormFieldKind.plain, 'double') => 'DoubleFieldController()',
      (FormFieldKind.plain, 'String' || 'String?') => 'StringFieldController()',
      (FormFieldKind.plain, 'bool') => 'EnumFieldController<int>(fallback: 0)',
      _ => throw InvalidGenerationSourceError(
        'Unsupported field ${field.dartName}: ${field.dartType}',
      ),
    };
    if (expression.startsWith('EnumFieldController')) {
      return '  late final ${controller}Controller = registerController(\n'
          '    $expression,\n'
          '  );';
    }
    return '  late final ${controller}Controller = '
        'registerController($expression);';
  }

  void _emitAfterApply(StringBuffer buffer, FormGenerationModel model) {
    final parameter = _entityParameterName(model.entityClassName);
    buffer.writeln(
      '  void _afterApplyCandidate(${model.entityClassName} $parameter) {}',
    );
  }

  void _emitApply(StringBuffer buffer, FormGenerationModel model) {
    final parameter = _entityParameterName(model.entityClassName);
    buffer.writeln(
      '  void _applyCandidate(${model.entityClassName} $parameter) {',
    );
    for (final field in model.fields) {
      final controller = controllerName(field);
      final value = '$parameter.${field.dartName}';
      if (!model.skeletonEnabled && field.dartType == 'String?') {
        buffer.writeln('    _${controller}Original = $value;');
      }
      final init = switch (field.dartType) {
        'bool' => '$value ? 1 : 0',
        'String?' => "$value ?? ''",
        _ => value,
      };
      buffer.writeln('    ${controller}Controller.init($init);');
    }
    // Semantic hook after loading the entity (e.g. cascade-refresh of edit
    // specs); overridden on the hand-written side.
    buffer
      ..writeln('    _afterApplyCandidate($parameter);')
      ..writeln('  }');
  }

  void _emitCollect(StringBuffer buffer, FormGenerationModel model) {
    buffer.writeln('  ${model.entityClassName} _collectCandidate() {');
    for (final field in model.fields) {
      if (field.dartType != 'String?') continue;
      final controller = controllerName(field);
      buffer.writeln(
        '    final ${controller}Text = ${controller}Controller.collect();',
      );
    }
    buffer.writeln('    return ${model.entityClassName}(');
    for (final field in model.fields) {
      final controller = controllerName(field);
      final String collect;
      if (field.dartType == 'String?') {
        final original = model.skeletonEnabled
            ? 'entity.value?.${field.dartName}'
            : '_${controller}Original';
        collect =
            "${controller}Text.isEmpty && $original != '' ? null : ${controller}Text";
      } else if (field.dartType == 'bool') {
        collect = '${controller}Controller.collect() == 1';
      } else {
        collect = '${controller}Controller.collect()';
      }
      buffer.writeln('      ${field.dartName}: $collect,');
    }
    buffer
      ..writeln('    );')
      ..writeln('  }');
  }

  void _emitDispose(StringBuffer buffer, FormGenerationModel model) {
    buffer
      ..writeln('  void dispose() {')
      ..writeln('    disposeControllers();')
      ..writeln('  }');
  }

  void _emitInitSignals(StringBuffer buffer, FormGenerationModel model) {
    buffer
      ..writeln('  Future<void> initSignals({${model.keyType}? key}) async {')
      ..writeln('    loading.value = true;')
      ..writeln('    errorMessage.value = null;')
      ..writeln('    try {')
      ..writeln('      if (key == null) {')
      ..writeln(
        '        final blank = await _repository.create${model.baseName}();',
      )
      // When a slow query returns, the page may already be disposed
      // (disposeControllers); writing to a TextEditingController then throws
      // a FlutterError in debug mode.
      ..writeln('        if (isDisposed) return;')
      ..writeln('        entity.value = blank;')
      ..writeln('        _applyCandidate(blank);')
      ..writeln('        persistedKey.value = null;')
      ..writeln('        return;')
      ..writeln('      }')
      ..writeln(
        '      final result = await _repository.get${model.baseName}(key);',
      )
      ..writeln('      if (result == null) {')
      ..writeln("        throw RecordNotFoundException('record not found');")
      ..writeln('      }')
      ..writeln('      if (isDisposed) return;')
      ..writeln('      entity.value = result;')
      ..writeln('      _applyCandidate(result);')
      ..writeln('      persistedKey.value = key;')
      ..writeln('    } catch (error, stackTrace) {')
      ..writeln('      entity.value = null;')
      ..writeln('      errorMessage.value = FoxyExceptions.describe(error);')
      ..writeln(
        "      LoggerUtil.instance.e('Failed to load details', error: error, stackTrace: stackTrace);",
      )
      ..writeln('      rethrow;')
      ..writeln('    } finally {')
      ..writeln('      loading.value = false;')
      ..writeln('    }')
      ..writeln('  }');
  }

  void _emitLogActivity(StringBuffer buffer, FormGenerationModel model) {
    final nameField = model.fields
        .where((f) => f.dartName == 'name')
        .firstOrNull;
    final entityNameExpr = nameField == null
        ? model.singleKeyFieldName != null
              ? '\'${model.baseName} \${${model.entityCamelName}.${model.singleKeyFieldName}}\''
              : '\'${model.baseName}\''
        : nameField.dartType == 'String?'
        ? '${model.entityCamelName}.name ?? \'\''
        : '${model.entityCamelName}.name';
    buffer
      ..writeln(
        '  /// Fires the activity-log event after a write; persistence is handled by\n'
        '  /// the single ActivityLogListener aspect.',
      )
      ..writeln(
        '  void _logActivity(ActivityActionType action, '
        '${model.entityClassName} ${model.entityCamelName}) {',
      )
      ..writeln(
        '    EntityWrittenEvent.publish(GetIt.instance.get<EventBus>(), ActivityLogEntity(',
      )
      ..writeln('      module: \'${model.moduleName}\',')
      ..writeln('      actionType: action,')
      ..writeln('      entityName: $entityNameExpr,')
      ..writeln('      createdAt: DateTime.now(),')
      ..writeln('    ));')
      ..writeln('  }');
  }

  void _emitPersist(StringBuffer buffer, FormGenerationModel model) {
    // Only the sequence changes on retry. Keep other in-flight edits.
    final sequence = model.keyType == 'int'
        ? model.singleKeyFieldName
        : model.autoIncrementKey;
    final returnsKey = sequence != null && sequence.isNotEmpty;
    final updateKeyWrite = model.singleKeyFieldName != null
        ? 'candidate.${model.singleKeyFieldName}'
        : '${model.baseName}Key.fromEntity(candidate)';
    buffer
      ..writeln(
        '  Future<void> persist() => EntityWrittenEvent.capture(() async {',
      )
      ..writeln('    if (!canSave) {')
      ..writeln("      throw RecordNotFoundException('detail not loaded');")
      ..writeln('    }')
      ..writeln('    if (submitting.value) {')
      ..writeln("      throw BusyException('operation already in progress');")
      ..writeln('    }')
      ..writeln('    submitting.value = true;')
      ..writeln('    errorMessage.value = null;')
      ..writeln('    try {')
      ..writeln(
        '      ${returnsKey ? 'var' : 'final'} candidate = _collectCandidate();',
      )
      ..writeln('      final originalKey = persistedKey.value;')
      ..writeln('      final action = originalKey == null')
      ..writeln('          ? ActivityActionType.create')
      ..writeln('          : ActivityActionType.update;')
      ..writeln('      if (originalKey == null) {')
      ..writeln(
        '        final ${returnsKey ? 'storedKey' : '_'} = '
        'await _repository.store${model.baseName}(candidate);',
      )
      ..writeln(
        returnsKey
            ? '        persistedKey.value = storedKey;'
            : '        persistedKey.value = $updateKeyWrite;',
      );
    if (returnsKey) {
      final stored = model.keyType == 'int'
          ? 'storedKey'
          : 'storedKey.$sequence';
      final keyField = model.fields
          .where((field) => field.dartName == sequence)
          .firstOrNull;
      buffer
        ..writeln('        if ($stored != candidate.$sequence) {')
        ..writeln(
          '          candidate = candidate.copyWith($sequence: $stored);',
        );
      if (keyField != null) {
        buffer.writeln(
          '          applyStoredKey(${controllerName(keyField)}Controller, $stored);',
        );
      }
      buffer.writeln('        }');
    }
    buffer
      ..writeln('      } else {')
      ..writeln(
        '        await _repository.update${model.baseName}('
        'originalKey, candidate);',
      )
      ..writeln('        persistedKey.value = $updateKeyWrite;')
      ..writeln('      }')
      ..writeln('      entity.value = candidate;')
      ..writeln('      _logActivity(action, candidate);')
      ..writeln('    } catch (error) {')
      ..writeln('      errorMessage.value = FoxyExceptions.describe(error);')
      ..writeln('      rethrow;')
      ..writeln('    } finally {')
      ..writeln('      submitting.value = false;')
      ..writeln('    }')
      ..writeln('  });');
  }

  void _emitSkeletonFields(StringBuffer buffer, FormGenerationModel model) {
    buffer
      ..writeln(
        '  final _repository = GetIt.instance.get<${model.repositoryClassName}>();',
      )
      ..writeln()
      ..writeln('  final entity = signal<${model.entityClassName}?>(null);')
      ..writeln()
      ..writeln('  final persistedKey = signal<${model.keyType}?>(null);')
      ..writeln()
      ..writeln('  final loading = signal(false);')
      ..writeln()
      ..writeln('  final submitting = signal(false);')
      ..writeln()
      ..writeln('  final errorMessage = signal<FoxyMessage?>(null);')
      ..writeln();
  }

  /// `TalentEntity` → `talent` (matches the Repository's entity parameter
  /// naming; reserved words get a trailing underscore).
  String _entityParameterName(String entityClassName) =>
      entityParameterName(entityClassName);

  /// `EnumFieldController` expression: the fallback type decides the
  /// generic type and the literal.
  String _enumExpression(FormFieldModel field) {
    final fallback = field.enumFallback;
    if (fallback is String) {
      return 'EnumFieldController<String>'
          '(fallback: ${dartStringLiteral(fallback)})';
    }
    return 'EnumFieldController<int>(fallback: $fallback)';
  }
}
