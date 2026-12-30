import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/activity_log/page/activity_log_presentation.dart';
import 'package:foxy/feature/game_data/item/entity/item_display_info_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_random_properties_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_random_suffix_entity.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  group('Item DBC standalone modules', () {
    test('Entities serialize expected DBC columns for export round-trips', () {
      expect(
        const ItemRandomPropertiesEntity().toJson().keys.toSet(),
        DbcDefinitions.byTable['dbc_item_random_properties']!.schema.fields
            .map((field) => field.name)
            .toSet(),
      );
      expect(
        const ItemRandomSuffixEntity().toJson().keys.toSet(),
        DbcDefinitions.byTable['dbc_item_random_suffix']!.schema.fields
            .map((field) => field.name)
            .toSet(),
      );
      expect(
        const ItemDisplayInfoEntity().toJson().keys.toSet(),
        DbcDefinitions.byTable['dbc_item_display_info']!.schema.fields
            .map((field) => field.name)
            .toSet(),
      );
    });

    test('ActivityLogPresentation resolves Chinese table names for item DBC modules', () {
      expect(
        ActivityLogPresentation.tableDisplayName(
          'dbc_item_random_properties',
          texts: FoxyTexts.chinese,
        ),
        '随机属性',
      );
      expect(
        ActivityLogPresentation.tableDisplayName(
          'dbc_item_random_suffix',
          texts: FoxyTexts.chinese,
        ),
        '随机后缀',
      );
      expect(
        ActivityLogPresentation.tableDisplayName(
          'dbc_item_display_info',
          texts: FoxyTexts.chinese,
        ),
        '物品外观',
      );
    });

    test('RouterMenu exposes standalone list titles for all three item DBC modules', () {
      expect(
        FoxyTexts.chinese.resolve(RouterMenu.itemRandomProperties.title),
        '随机属性',
      );
      expect(
        FoxyTexts.chinese.resolve(RouterMenu.itemRandomSuffix.title),
        '随机后缀',
      );
      expect(
        FoxyTexts.chinese.resolve(RouterMenu.itemDisplayInfo.title),
        '物品外观',
      );
    });
  });
}
