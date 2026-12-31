import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/table_display_names.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_field_help_resolver.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals.dart';

void main() {
  group('FoxyFieldHelpResolver', () {
    final resolver = FoxyFieldHelpResolver(
      semantics: GameDataFieldSemantics.values,
      tableLabelOf: TableDisplayNames.messageOf,
      texts: FoxyTexts.chinese,
    );

    test('returns null for unannotated columns and unknown tables', () {
      expect(resolver.resolve('item_template', 'name'), isNull);
      expect(resolver.resolve('unknown_table', 'entry'), isNull);
    });

    test(
      'skips plain enum, flags, and reference columns without descriptions',
      () {
        expect(resolver.resolve('item_template', 'Quality'), isNull);
        expect(resolver.resolve('item_template', 'AllowableClass'), isNull);
        expect(resolver.resolve('item_template', 'itemset'), isNull);
      },
    );

    test(
      'formats reference fields with negativeMeaning and skips plain ones',
      () {
        final eventHelp = resolver.resolve('game_event_creature', 'eventEntry');
        expect(eventHelp, isNotNull);
        expect(eventHelp!.column, 'eventEntry');
        expect(eventHelp.summary, contains('game_event.eventEntry'));
        expect(
          eventHelp.details.any(
            (entry) => entry.key == '负数' && entry.value == '事件未激活时生成',
          ),
          isTrue,
        );
      },
    );

    test(
      'formats descriptions across number, text, enum, flags, and reference',
      () {
        final customResolver = FoxyFieldHelpResolver(
          semantics: {
            'sample': {
              'bare': ColumnSemantics.number(label: FoxyMessage.literal('纯数字')),
              'delay': ColumnSemantics.number(
                label: FoxyMessage.literal('攻击速度'),
                specialValues: {0: FoxyMessage.literal('不可挥动')},
                description: FoxyMessage.literal('单位毫秒，2000 表示 2.0 秒。'),
              ),
              'script': ColumnSemantics.text(
                label: FoxyMessage.literal('脚本名'),
                description: FoxyMessage.literal('绑定服务端 C++ 脚本名称。'),
              ),
              'quality': ColumnSemantics.enumValues(
                label: FoxyMessage.literal('品质'),
                values: {0: FoxyMessage.literal('粗糙')},
                description: FoxyMessage.literal('决定物品名称颜色与分解规则。'),
              ),
              'flags': ColumnSemantics.flags(
                label: FoxyMessage.literal('标志'),
                flags: [ColumnFlag(value: 1, label: FoxyMessage.literal('唯一'))],
                description: FoxyMessage.literal('按位叠加控制物品特殊行为。'),
              ),
              'disenchant': ColumnSemantics.reference(
                label: FoxyMessage.literal('分解掉落'),
                reference: ColumnReference(
                  table: 'disenchant_loot_template',
                  column: 'Entry',
                ),
                description: FoxyMessage.literal('需同时设置分解所需附魔技能才会生效。'),
              ),
            },
          },
          tableLabelOf: TableDisplayNames.messageOf,
          texts: FoxyTexts.chinese,
        );

        expect(customResolver.resolve('sample', 'bare'), isNull);

        final delayHelp = customResolver.resolve('sample', 'delay');
        expect(delayHelp, isNotNull);
        expect(delayHelp!.summary, '单位毫秒，2000 表示 2.0 秒。');
        expect(delayHelp.details, [(key: '0', value: '不可挥动')]);

        final scriptHelp = customResolver.resolve('sample', 'script');
        expect(scriptHelp?.summary, '绑定服务端 C++ 脚本名称。');

        final qualityHelp = customResolver.resolve('sample', 'quality');
        expect(qualityHelp?.summary, '决定物品名称颜色与分解规则。');
        expect(qualityHelp?.details, isEmpty);

        final flagsHelp = customResolver.resolve('sample', 'flags');
        expect(flagsHelp?.summary, '按位叠加控制物品特殊行为。');
        expect(flagsHelp?.details, isEmpty);

        final disenchantHelp = customResolver.resolve('sample', 'disenchant');
        expect(disenchantHelp?.summary, '需同时设置分解所需附魔技能才会生效。');
      },
    );

    test('formats number special values and conditional semantics without description', () {
      final timerHelp = resolver.resolve(
        'foxy.dbc_achievement_criteria',
        'Timer_time',
      );
      expect(timerHelp, isNotNull);
      expect(timerHelp!.summary, '特殊数值说明');
      expect(timerHelp.details, [(key: '0', value: '不计时')]);

      final conditionalHelp = resolver.resolve('conditions', 'ConditionValue1');
      expect(conditionalHelp, isNotNull);
      expect(conditionalHelp!.summary, contains('ConditionTypeOrReference'));
      expect(conditionalHelp.details, isNotEmpty);
    });

    test('uses English parentheses and list separators in English locale', () {
      final englishResolver = resolver.localized(FoxyTexts.english);
      final eventHelp = englishResolver.resolve(
        'game_event_creature',
        'eventEntry',
      );
      expect(eventHelp, isNotNull);
      expect(eventHelp!.summary, contains('(game_event.eventEntry)'));
      expect(eventHelp.summary, isNot(contains('（')));

      final conditionalHelp = englishResolver.resolve(
        'conditions',
        'ConditionValue1',
      );
      expect(conditionalHelp, isNotNull);
      expect(conditionalHelp!.summary, contains('(ConditionTypeOrReference)'));
      expect(conditionalHelp.summary, isNot(contains('（')));
      expect(conditionalHelp.summary, isNot(contains('、')));
    });

    test('resolves DBC tables with or without the foxy prefix', () {
      final prefixed = resolver.resolve('foxy.dbc_spell', 'EffectMiscValue0');
      final bare = resolver.resolve('dbc_spell', 'effectmiscvalue0');
      expect(prefixed, isNotNull);
      expect(bare, isNotNull);
      expect(bare!.title, prefixed!.title);
      expect(bare.column, 'EffectMiscValue0');
    });

    test('extracts physical column names from standard form inputs', () {
      final intController = IntFieldController();
      final stringController = StringFieldController();
      addTearDown(() {
        intController.dispose();
        stringController.dispose();
      });

      final numberInput = FoxyNumberInput<int>(
        controller: intController,
        placeholder: 'Timer_time',
      );
      final stringInput = FoxyStringInput(
        controller: stringController,
        placeholder: 'name',
      );

      expect(
        FoxyFieldHelpResolver.extractColumnName(numberInput),
        'Timer_time',
      );
      expect(
        resolver
            .resolveForWidget(
              'foxy.dbc_achievement_criteria',
              numberInput,
              null,
            )
            ?.details,
        [(key: '0', value: '不计时')],
      );
      expect(
        resolver.resolveForWidget('item_template', stringInput, null),
        isNull,
      );
      expect(
        resolver
            .resolveForWidget('item_template', const SizedBox(), 'subclass')
            ?.title,
        '物品子类别',
      );
    });

    testWidgets(
      'FoxyDetailFormScope and FoxyFormDialog wire field help from tableName',
      (tester) async {
        final getIt = GetIt.instance;
        final hadResolver = getIt.isRegistered<FoxyFieldHelpResolver>();
        if (!hadResolver) {
          getIt.registerSingleton<FoxyFieldHelpResolver>(resolver);
          addTearDown(() async {
            if (getIt.isRegistered<FoxyFieldHelpResolver>()) {
              await getIt.unregister<FoxyFieldHelpResolver>();
            }
          });
        }

        final vm = _FakeDetailViewModel();
        final loading = signal(false);
        final submitting = signal(false);
        final errorMessage = signal<FoxyMessage?>(null);
        addTearDown(() {
          vm.disposeControllers();
          loading.dispose();
          submitting.dispose();
          errorMessage.dispose();
        });

        await tester.pumpWidget(
          ShadApp(
            theme: FoxyTheme.light(),
            home: Scaffold(
              body: FoxyDetailFormScope(
                viewModel: vm,
                loading: loading,
                submitting: submitting,
                errorMessage: errorMessage,
                onSave: () async {},
                child: Column(
                  children: [
                    FoxyFormItem(
                      label: '名称',
                      child: FoxyStringInput(
                        controller: vm.nameController,
                        placeholder: 'name',
                      ),
                    ),
                    FoxyFormItem(
                      label: '套装',
                      child: FoxyNumberInput<int>(
                        controller: vm.itemSetController,
                        placeholder: 'itemset',
                      ),
                    ),
                    FoxyFormItem(
                      label: '子类别',
                      fieldKey: 'subclass',
                      child: FoxyNumberInput<int>(
                        controller: vm.subclassController,
                        placeholder: 'subclass',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Only the conditional field gets a help popover; plain references do not.
        expect(find.byType(ShadPopover), findsOneWidget);
        await tester.tap(find.text('子类别'));
        await tester.pumpAndSettle();
        expect(find.textContaining('物品类别（class）'), findsOneWidget);

        // Sub-table dialogs also resolve semantics when tableName is set.
        await tester.pumpWidget(
          ShadApp(
            theme: FoxyTheme.light(),
            home: Scaffold(
              body: FoxyFormDialog(
                title: '编辑条件',
                tableName: 'foxy.dbc_achievement_criteria',
                child: FoxyFormItem(
                  label: '计时上限',
                  child: FoxyNumberInput<int>(
                    controller: vm.itemSetController,
                    placeholder: 'Timer_time',
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(ShadPopover), findsOneWidget);
        await tester.tap(find.text('计时上限'));
        await tester.pumpAndSettle();
        expect(find.text('不计时'), findsOneWidget);
      },
    );
  });
}

class _FakeDetailViewModel with FieldControllerMixin {
  late final nameController = registerController(StringFieldController());
  late final itemSetController = registerController(IntFieldController());
  late final subclassController = registerController(IntFieldController());

  @override
  String get formTableName => 'item_template';
}
