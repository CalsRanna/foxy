import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  group('FoxyEntityPickerValues', () {
    const filters = [
      FoxyEntityPickerFilter.integer(FoxyMessage.literal('编号'), fallback: -1),
      FoxyEntityPickerFilter(FoxyMessage.literal('名称')),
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
      const zeroFilters = [
        FoxyEntityPickerFilter.integer(FoxyMessage.literal('编号')),
      ];
      final values = FoxyEntityPickerValues(zeroFilters, const ['']);

      expect(values.integer(0), 0);
    });

    test('text returns the raw input', () {
      final values = FoxyEntityPickerValues(filters, const ['1', ' 名称 ']);

      expect(values.text(1), ' 名称 ');
    });
  });

  group('FoxyEntityPickerDelegate', () {
    FoxyEntityPickerDelegate<int> buildDelegate(
      List<FoxyEntityPickerFilter> filters,
    ) {
      return FoxyEntityPickerDelegate<int>(
        title: FoxyMessage.literal('测试'),
        errorLabel: FoxyMessage.literal('查询失败'),
        filters: filters,
        columns: [
          FoxyEntityPickerColumn<int>(
            header: FoxyMessage.literal('编号'),
            width: 120,
            text: (value) => value.toString(),
          ),
        ],
        idOf: (value) => value,
        fetch: (_, _) async => const [],
        count: (_) async => 0,
      );
    }

    test('accepts 1 or 2 filters', () {
      expect(
        () => buildDelegate(const [
          FoxyEntityPickerFilter(FoxyMessage.literal('编号')),
        ]),
        returnsNormally,
      );
      expect(
        () => buildDelegate(const [
          FoxyEntityPickerFilter(FoxyMessage.literal('编号')),
          FoxyEntityPickerFilter(FoxyMessage.literal('名称')),
        ]),
        returnsNormally,
      );
    });

    test(
      'rejects 0 or 3 filters to stay aligned with FoxyDialog.filterBar',
      () {
        expect(() => buildDelegate(const []), throwsA(isA<AssertionError>()));
        expect(
          () => buildDelegate(const [
            FoxyEntityPickerFilter(FoxyMessage.literal('一')),
            FoxyEntityPickerFilter(FoxyMessage.literal('二')),
            FoxyEntityPickerFilter(FoxyMessage.literal('三')),
          ]),
          throwsA(isA<AssertionError>()),
        );
      },
    );
  });
}
