import 'package:foxy/shared/form/field_controller.dart';
import 'package:test/test.dart';

void main() {
  group('IntFilterFieldController', () {
    test('empty text collects the fallback', () {
      final controller = IntFilterFieldController(fallback: -1);
      addTearDown(controller.dispose);

      expect(controller.collect(), -1);
    });

    test('whitespace and unparsable text collect the fallback', () {
      final controller = IntFilterFieldController(fallback: 0);
      addTearDown(controller.dispose);

      controller.controller.text = '   ';
      expect(controller.collect(), 0);

      controller.controller.text = 'abc';
      expect(controller.collect(), 0);
    });

    test('valid text collects the parsed integer', () {
      final controller = IntFilterFieldController(fallback: 0);
      addTearDown(controller.dispose);

      controller.controller.text = ' 42 ';
      expect(controller.collect(), 42);
    });

    test(
      'optional collection distinguishes blanks, zero and invalid drafts',
      () {
        final controller = IntFilterFieldController(fallback: -1);
        addTearDown(controller.dispose);

        controller.controller.text = '  ';
        expect(controller.collectOptional(), isNull);
        controller.controller.text = ' 0 ';
        expect(controller.collectOptional(), 0);
        controller.controller.text = ' -1 ';
        expect(controller.collectOptional(), -1);
        for (final draft in ['-', '1.5', 'abc', '99999999999999999999']) {
          controller.controller.text = draft;
          expect(controller.collectOptional, throwsFormatException);
          expect(controller.collect(), -1);
        }
      },
    );

    test('init formats the value and clear restores the fallback', () {
      final controller = IntFilterFieldController(fallback: -1)..init(7);
      addTearDown(controller.dispose);

      expect(controller.controller.text, '7');
      expect(controller.collect(), 7);

      controller.clear();
      expect(controller.controller.text, isEmpty);
      expect(controller.collect(), -1);
    });
  });
}
