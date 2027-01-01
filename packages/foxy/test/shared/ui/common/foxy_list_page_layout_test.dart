import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/common/foxy_list_page_layout.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'List titles are centered vertically while detail titles sit close to tabs',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1000, 600);
      addTearDown(tester.view.reset);

      final name = StringFieldController();
      addTearDown(name.dispose);
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyListPageLayout(
              title: '生物列表',
              filters: [
                FoxyStringInput(
                  controller: name,
                  placeholder: '名称',
                  onSubmitted: (_) {},
                ),
              ],
              onSearch: () {},
              child: FoxyTableSection(
                onCreate: () {},
                page: 1,
                total: 0,
                onPageChange: (_) {},
                table: const SizedBox.expand(),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final listHeader = find.byType(FoxyPageHeader);
      expect(
        tester.getSize(listHeader).height,
        FoxyTheme.buttonSizeMd + 2 * FoxyTheme.spacingLg,
      );
      expect(
        tester.getCenter(find.byType(FoxyHeader)).dy,
        tester.getCenter(listHeader).dy,
      );
      final tableRect = tester.getRect(find.byType(FoxyTableSection));
      expect(tableRect.left, FoxyTheme.spacingLg);
      expect(
        tableRect.top,
        tester.getBottomLeft(listHeader).dy + FoxyTheme.spacingLg,
      );
      expect(
        tester.getBottomLeft(find.text('生物列表')).dy,
        lessThan(tester.getTopLeft(find.widgetWithText(ShadButton, '新增')).dy),
      );
      final listDecoration =
          tester
                  .widget<Container>(
                    find
                        .descendant(
                          of: listHeader,
                          matching: find.byType(Container),
                        )
                        .first,
                  )
                  .decoration
              as BoxDecoration;
      expect(
        listDecoration.color,
        FoxyTheme.colorsOf(tester.element(listHeader)).card,
      );
      expect(
        (listDecoration.border! as Border).bottom.color,
        FoxyTheme.colorsOf(tester.element(listHeader)).border,
      );

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyDetailPageLayout(
              title: '生物详情',
              persistedKey: 1,
              recordKey: '#1',
              child: FoxyTab(
                tabs: const [Text('基本信息')],
                contents: const [SizedBox.expand()],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        tester.getSize(find.byType(FoxyPageHeader)).height,
        FoxyTheme.spacingLg + FoxyTheme.buttonSizeMd + FoxyTheme.spacingXs,
      );
    },
  );

  testWidgets(
    'Filters use a single column and support English labels and integer sentinels',
    (tester) async {
      final id = IntFilterFieldController(fallback: -1);
      final name = StringFieldController();
      final title = StringFieldController();
      final text = StringFieldController();
      addTearDown(id.dispose);
      addTearDown(name.dispose);
      addTearDown(title.dispose);
      addTearDown(text.dispose);
      var searches = 0;
      void search() => searches++;
      final t = FoxyTexts.english;
      await tester.pumpWidget(
        FoxyTextScope(
          texts: t,
          child: ShadApp(
            theme: FoxyTheme.light(),
            home: Scaffold(
              body: FoxyListPageLayout(
                title: 'Records',
                filters: [
                  FoxyIntFilterInput(
                    controller: id,
                    placeholder: 'ID',
                    onSubmitted: (_) => search(),
                  ),
                  FoxyStringInput(
                    controller: name,
                    placeholder: 'Name (name)',
                    onSubmitted: (_) => search(),
                  ),
                  FoxyStringInput(
                    controller: title,
                    placeholder: 'Title (Title)',
                    onSubmitted: (_) => search(),
                  ),
                  FoxyStringInput(
                    controller: text,
                    placeholder: 'Text (body)',
                    onSubmitted: (_) => search(),
                  ),
                ],
                onSearch: search,
                child: FoxyTableSection(
                  onCreate: () {},
                  page: 1,
                  total: 0,
                  onPageChange: (_) {},
                  table: const SizedBox.expand(),
                ),
              ),
            ),
          ),
        ),
      );

      Future<void> tap(String label) async {
        await tester.tap(find.widgetWithText(ShadButton, label));
        await tester.pumpAndSettle();
      }

      await tap('Filter');
      final dialog = tester.widget<FoxyDialog>(find.byType(FoxyDialog));
      expect(dialog.size, DialogSize.medium);
      expect(dialog.description, isNull);
      final fields = find.byType(FoxyFormItem);
      expect(fields, findsNWidgets(4));
      final first = tester.getRect(fields.first);
      for (var i = 1; i < 4; i++) {
        final field = tester.getRect(fields.at(i));
        expect(field.left, first.left);
        expect(field.right, first.right);
        expect(
          field.top - tester.getBottomLeft(fields.at(i - 1)).dy,
          FoxyTheme.spacingLg,
        );
      }
      expect(find.widgetWithText(FoxyFormItem, 'Name'), findsOneWidget);
      expect(find.widgetWithText(ShadInput, 'name'), findsOneWidget);
      final inputs = find.byType(EditableText);
      expect(tester.getSize(inputs.first), tester.getSize(inputs.last));
      await tester.enterText(inputs.first, '0');
      await tester.enterText(inputs.last, '  value  ');
      expect(id.controller.text, isEmpty);
      expect(text.collect(), isEmpty);
      await tap('Search');
      expect(searches, 1);
      expect(find.text('ID 0'), findsOneWidget);
      expect(find.text('Text value'), findsOneWidget);
      expect(text.collect(), 'value');

      await tap('Filter');
      await tester.enterText(inputs.last, 'draft');
      await tester.tapAt(const Offset(8, 8));
      await tester.pumpAndSettle();
      expect(find.byType(FoxyDialog), findsNothing);
      expect(searches, 1);
      expect(find.text('Text value'), findsOneWidget);

      await tap('Filter');
      await tester.enterText(inputs.first, '-1');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(searches, 2);
      expect(id.collect(), -1);
      expect(id.controller.text, isEmpty);
      expect(find.text('ID 0'), findsNothing);
      expect(find.text('Text value'), findsOneWidget);

      final longValue = 'value' * 20;
      await tap('Filter');
      await tester.enterText(inputs.last, longValue);
      await tap('Search');
      final badge = find.widgetWithText(ShadButton, 'Text $longValue');
      expect(tester.getSize(badge).width, lessThanOrEqualTo(240));
      expect(
        tester.widget<Text>(find.text('Text $longValue')).overflow,
        TextOverflow.ellipsis,
      );
      await tap('Filter');
      expect(
        tester.widget<EditableText>(inputs.last).controller.text,
        longValue,
      );
      await tap('Cancel');
    },
  );
}
