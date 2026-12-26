import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
  for (final (description, label, valid) in [
    ('ignore whitespace between six Chinese characters', '一二三 四五六', true),
    ('reject seven Chinese characters', '一二三四五六七', false),
    ('allow twelve ASCII characters', '123456789012', true),
    ('reject thirteen ASCII characters', '1234567890123', false),
    ('allow full-width punctuation at the limit', '贴图（上臂）', true),
    ('count full-width punctuation as two units', '贴图 0（上臂）', false),
  ]) {
    testWidgets('Form labels $description', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FoxyFormItem(label: label, child: const SizedBox()),
          ),
        ),
      );

      expect(tester.takeException(), valid ? isNull : isA<AssertionError>());
    });
  }
}
