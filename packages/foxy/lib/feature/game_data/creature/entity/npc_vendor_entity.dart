import 'package:foxy/feature/game_data/creature/semantics/npc_vendor_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';

part 'npc_vendor_entity.g.dart';

/// NPC vendor items — maps to the npc_vendor table (composite key: entry +
/// item + ExtendedCost)

@FoxyBriefEntity()
@FoxyBriefField.text('creatureName')
@FoxyBriefField.text('creatureLocaleName')
@FoxyBriefField.text('itemName')
@FoxyBriefField.text('itemLocaleName')
@FoxyBriefField.integer('itemQuality')
@FoxyBriefField.text('itemIcon')
@FoxyFullEntity()
class NpcVendorEntity with _NpcVendorEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '显示槽位',
    specialValues: {0: '自动排列'},
    description: '商品在商人购买界面中的显示排序位置；填 0 由服务端自动排序。',
  )
  @FoxyFullField('slot')
  final int slot;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '物品或商品列表',
    dependsOn: ['item'],
    branches: NpcVendorFieldSemantics.item,
    description: '正数为直接出售的物品编号（item_template.entry），负数为引用的共享商品列表编号。',
  )
  @FoxyFullField('item', key: true)
  final int item;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '限量库存',
    specialValues: {0: '无限供应'},
    description: '商人最多可库存的限量件数；填 0 表示无限供应，大于 0 时需配合补货间隔（incrtime）刷新库存。',
  )
  @FoxyFullField('maxcount')
  final int maxcount;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '补货间隔',
    description: '限量商品补充 1 次库存的间隔时间，单位为秒；仅在限量库存（maxcount > 0）时生效。',
  )
  @FoxyFullField('incrtime')
  final int incrtime;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '购买条件 ID',
    table: 'foxy.dbc_item_extended_cost',
    column: 'ID',
  )
  @FoxyFullField('ExtendedCost', key: true)
  final int extendedCost;

  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const NpcVendorEntity({
    this.entry = 0,
    this.slot = 0,
    this.item = 0,
    this.maxcount = 0,
    this.incrtime = 0,
    this.extendedCost = 0,
    this.verifiedBuild = 0,
  });

  factory NpcVendorEntity.fromJson(Map<String, dynamic> json) =>
      _NpcVendorEntityMixin.fromJson(json);
}

extension BriefNpcVendorEntityDisplay on BriefNpcVendorEntity {
  String get displayCreatureName =>
      creatureLocaleName.isNotEmpty ? creatureLocaleName : creatureName;

  String get displayName {
    if (item < 0) return '商品列表 #${-item}';
    return itemLocaleName.isNotEmpty ? itemLocaleName : itemName;
  }
}
