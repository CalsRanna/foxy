import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/constant/dbc_definitions.dart';
import 'package:foxy/entity/item_display_info_entity.dart';
import 'package:foxy/entity/item_random_properties_entity.dart';
import 'package:foxy/entity/item_random_suffix_entity.dart';
import 'package:foxy/page/dashboard/component/activity_log_presentation.dart';
import 'package:foxy/router/router_menu.dart';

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
        ActivityLogPresentation.tableDisplayName('dbc_item_random_properties'),
        '随机属性',
      );
      expect(
        ActivityLogPresentation.tableDisplayName('dbc_item_random_suffix'),
        '随机后缀',
      );
      expect(
        ActivityLogPresentation.tableDisplayName('dbc_item_display_info'),
        '物品外观',
      );
    });

    test('RouterMenu exposes standalone list titles for all three item DBC modules', () {
      expect(RouterMenu.itemRandomProperties.title, '随机属性');
      expect(RouterMenu.itemRandomSuffix.title, '随机后缀');
      expect(RouterMenu.itemDisplayInfo.title, '物品外观');
    });
  });
}
