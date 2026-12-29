import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

/// Mirrors `FoxyFormItem._labelWidth` so dynamic `IntegerFieldSpec.label`
/// values never exceed the 12-unit (6 Chinese characters) runtime assertion.
void main() {
  test('All GameObjectConstants data field labels fit within 12 units', () {
    for (final type in GameObjectConstants.gameObjectTypeOptions.keys) {
      for (var index = 0; index < 24; index++) {
        final spec = GameObjectConstants.dataFieldSpec(type, index);
        _expectValidLabelWidth(spec.label, 'GameObject type=$type data$index');
      }
    }
  });

  test('All SmartScriptConstants parameter labels fit within 12 units', () {
    for (final eventType in SmartScriptConstants.eventTypes.keys) {
      final config = SmartScriptConstants.eventParameterConfig(eventType);
      for (var i = 1; i <= 4; i++) {
        _expectValidLabelWidth(
          config.field(i).label,
          'SmartScript event=$eventType param$i',
        );
      }
    }
    for (final actionType in SmartScriptConstants.actionTypes.keys) {
      for (final param2 in const [0, 1]) {
        final config = SmartScriptConstants.actionParameterConfig(
          actionType,
          param2: param2,
        );
        for (var i = 1; i <= 6; i++) {
          _expectValidLabelWidth(
            config.field(i).label,
            'SmartScript action=$actionType (param2=$param2) param$i',
          );
        }
      }
    }
    for (final targetType in SmartScriptConstants.targetTypes.keys) {
      final config = SmartScriptConstants.targetParameterConfig(targetType);
      for (var i = 1; i <= 4; i++) {
        _expectValidLabelWidth(
          config.field(i).label,
          'SmartScript target=$targetType param$i',
        );
      }
    }
  });

  test('All ConditionValueConfig parameter labels fit within 12 units', () {
    for (final conditionType in ConditionTypes.conditionTypeOptions.keys) {
      final config = ConditionValueConfig.forType(conditionType);
      final specs = [config.value1, config.value2, config.value3];
      for (var i = 0; i < specs.length; i++) {
        _expectValidLabelWidth(
          specs[i].label,
          'Condition type=$conditionType value${i + 1}',
        );
      }
    }
  });
}

void _expectValidLabelWidth(FoxyFieldLabel field, String context) {
  for (final texts in [FoxyTexts.chinese, FoxyTexts.english]) {
    final label = texts.resolveField(field);
    expect(
      _labelWidth(label),
      lessThanOrEqualTo(12),
      reason:
          '$context [${texts.locale}] label "$label" exceeds FoxyFormItem width limit (12)',
    );
  }
}

bool _isWhitespace(int rune) {
  return rune == 0x20 || rune == 0x09 || rune == 0x0A || rune == 0x0D;
}

bool _isWideCharacter(int rune) {
  return (rune >= 0x3400 && rune <= 0x4DBF) ||
      (rune >= 0x4E00 && rune <= 0x9FFF) ||
      (rune >= 0xF900 && rune <= 0xFAFF) ||
      (rune >= 0x20000 && rune <= 0x2FA1F) ||
      (rune >= 0x3000 && rune <= 0x303F) ||
      (rune >= 0xFF01 && rune <= 0xFF60);
}

int _labelWidth(String label) {
  return label.runes.fold(0, (width, rune) {
    if (_isWhitespace(rune)) return width;
    return width + (_isWideCharacter(rune) ? 2 : 1);
  });
}
