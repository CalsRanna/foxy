import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:test/test.dart';

void main() {
  group('FoxyEntityPickerValues', () {
    const filters = [
      FoxyEntityPickerFilter.integer('编号', fallback: -1),
      FoxyEntityPickerFilter('名称'),
    ];

    test('integer parses valid text', () {
      final values = FoxyEntityPickerValues(filters, const [' 42 ', 'name']);

      expect(values.integer(0), 42);
      expect(values.text(1), 'name');
    });

    test('integer falls back for empty, whitespace and unparsable text', () {
      for (final text in ['', '   ', 'abc']) {
        final values = FoxyEntityPickerValues(filters, [text, '']);

        expect(values.integer(0), -1);
      }
    });

    test('integer uses the default zero fallback', () {
      const zeroFilters = [FoxyEntityPickerFilter.integer('编号')];
      final values = FoxyEntityPickerValues(zeroFilters, const ['']);

      expect(values.integer(0), 0);
    });

    test('text returns the raw input', () {
      final values = FoxyEntityPickerValues(filters, const ['1', ' 名称 ']);

      expect(values.text(1), ' 名称 ');
    });
  });
}
