import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
  testWidgets(
    'rebuilding FoxyTextScope with the same texts does not rebuild UI label dependents',
    (tester) async {
      var labelBuilds = 0;
      String? lastSearch;
      String? lastResults;
      final textsNotifier = ValueNotifier<FoxyTexts>(FoxyTexts.chinese);
      final tickNotifier = ValueNotifier<int>(0);
      addTearDown(textsNotifier.dispose);
      addTearDown(tickNotifier.dispose);

      final spy = _LabelSpy(
        onBuild: (search, results) {
          labelBuilds++;
          lastSearch = search;
          lastResults = results;
        },
      );

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: ValueListenableBuilder<int>(
            valueListenable: tickNotifier,
            child: spy,
            builder: (_, _, child) => ValueListenableBuilder<FoxyTexts>(
              valueListenable: textsNotifier,
              child: child,
              builder: (_, texts, innerChild) =>
                  FoxyTextScope(texts: texts, child: innerChild!),
            ),
          ),
        ),
      );

      expect(labelBuilds, 1);
      expect(lastSearch, '查询');
      expect(lastResults, '共 2 条');

      // Rebuilding the host without changing the language must not trigger
      // unnecessary FoxyUiLabels notifications.
      tickNotifier.value++;
      await tester.pump();
      expect(labelBuilds, 1);

      // Switching the language must rebuild dependents with the new labels.
      textsNotifier.value = FoxyTexts.english;
      await tester.pump();
      expect(labelBuilds, 2);
      expect(lastSearch, 'Search');
      expect(lastResults, '2 results');
    },
  );
}

class _LabelSpy extends StatelessWidget {
  final void Function(String search, String results) onBuild;

  const _LabelSpy({required this.onBuild});

  @override
  Widget build(BuildContext context) {
    final labels = FoxyUiLabels.of(context);
    onBuild(labels.search, labels.results(2));
    return const SizedBox.shrink();
  }
}
