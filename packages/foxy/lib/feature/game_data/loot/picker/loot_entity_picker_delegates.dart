import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/loot/entity/creature_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/disenchant_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/reference_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/disenchant_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/game_object_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/reference_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';

/// Entity picker delegates for the `loot` game-data domain.
class LootEntityPickerDelegates {
  static final instance = LootEntityPickerDelegates._();

  static FoxyEntityPickerDelegate<BriefCreatureLootTemplateEntity>
  get creatureLoot => instance._creatureLoot;

  static FoxyEntityPickerDelegate<BriefDisenchantLootTemplateEntity>
  get disenchantLoot => instance._disenchantLoot;

  static FoxyEntityPickerDelegate<BriefGameObjectLootTemplateEntity>
  get gameObjectLoot => instance._gameObjectLoot;

  static FoxyEntityPickerDelegate<BriefPickpocketingLootTemplateEntity>
  get pickpocketLoot => instance._pickpocketLoot;

  static FoxyEntityPickerDelegate<BriefReferenceLootTemplateEntity>
  get referenceLoot => instance._referenceLoot;

  static FoxyEntityPickerDelegate<BriefSkinningLootTemplateEntity>
  get skinningLoot => instance._skinningLoot;

  late final _creatureLoot =
      FoxyEntityPickerDelegate<BriefCreatureLootTemplateEntity>(
        title: FoxyConstMessages.metadataLootPickerKillLoot,
        errorLabel:
            FoxyConstMessages.metadataLootPickerLootTemplatesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyConstMessages.metadataLootPickerLootId,
          ),
          FoxyEntityPickerFilter(FoxyConstMessages.metadataItemPickerItemName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerLootId,
            width: 120,
            text: (BriefCreatureLootTemplateEntity t) => t.entry.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerItemName,
            cell: (BriefCreatureLootTemplateEntity t) {
              if (t.reference != 0) {
                return Builder(
                  builder: (context) => Text(
                    context.t.shared.lootEntityPickerDelegates.reference(
                      '${t.reference}',
                    ),
                  ),
                );
              }
              return Builder(
                builder: (context) => FoxyIconText(
                  iconPath: t.itemIcon,
                  name: t.displayName,
                  nameColor: FoxyTheme.itemQualityColorOf(
                    context,
                    t.itemQuality,
                  ),
                ),
              );
            },
          ),
        ],
        idOf: (BriefCreatureLootTemplateEntity t) => t.entry,
        fetch: (page, v) => GetIt.instance
            .get<CreatureLootTemplateRepository>()
            .getBriefLootTemplateRows(
              filter: CreatureLootTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<CreatureLootTemplateRepository>()
            .countLootTemplateRows(
              filter: CreatureLootTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
            ),
      );

  late final _disenchantLoot =
      FoxyEntityPickerDelegate<BriefDisenchantLootTemplateEntity>(
        title: FoxyConstMessages.metadataItemTemplateDisenchantId,
        errorLabel:
            FoxyConstMessages.metadataLootPickerDisenchantingLootSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyConstMessages.metadataLootPickerTemplateId,
          ),
          FoxyEntityPickerFilter(FoxyConstMessages.metadataItemPickerItemName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerTemplateId,
            width: 160,
            text: (BriefDisenchantLootTemplateEntity row) =>
                row.entry.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerItemName,
            cell: (BriefDisenchantLootTemplateEntity row) {
              if (row.reference != 0) {
                return Builder(
                  builder: (context) => Text(
                    context.t.shared.lootEntityPickerDelegates.reference(
                      '${row.reference}',
                    ),
                  ),
                );
              }
              return Builder(
                builder: (context) => FoxyIconText(
                  iconPath: row.itemIcon,
                  name: row.displayName,
                  nameColor: FoxyTheme.itemQualityColorOf(
                    context,
                    row.itemQuality,
                  ),
                ),
              );
            },
          ),
        ],
        idOf: (BriefDisenchantLootTemplateEntity row) => row.entry,
        fetch: (page, values) =>
            _disenchantLootRepository.getBriefLootTemplateRows(
              page: page,
              filter: DisenchantLootTemplateFilter(
                entry: values.integer(0),
                name: values.text(1),
              ),
            ),
        count: (values) => _disenchantLootRepository.countLootTemplateRows(
          filter: DisenchantLootTemplateFilter(
            entry: values.integer(0),
            name: values.text(1),
          ),
        ),
      );

  late final _gameObjectLoot =
      FoxyEntityPickerDelegate<BriefGameObjectLootTemplateEntity>(
        title: FoxyConstMessages.metadataLootPickerGameObjectDropTemplate,
        errorLabel:
            FoxyConstMessages.metadataLootPickerLootTemplatesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyConstMessages.metadataLootPickerLootId,
          ),
          FoxyEntityPickerFilter(FoxyConstMessages.metadataItemPickerItemName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerLootId,
            width: 120,
            text: (BriefGameObjectLootTemplateEntity t) => t.entry.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerItemName,
            cell: (BriefGameObjectLootTemplateEntity t) {
              if (t.reference != 0) {
                return Builder(
                  builder: (context) => Text(
                    context.t.shared.lootEntityPickerDelegates.reference(
                      '${t.reference}',
                    ),
                  ),
                );
              }
              return Builder(
                builder: (context) => FoxyIconText(
                  iconPath: t.itemIcon,
                  name: t.displayName,
                  nameColor: FoxyTheme.itemQualityColorOf(
                    context,
                    t.itemQuality,
                  ),
                ),
              );
            },
          ),
        ],
        idOf: (BriefGameObjectLootTemplateEntity t) => t.entry,
        fetch: (page, v) => GetIt.instance
            .get<GameObjectLootTemplateRepository>()
            .getBriefLootTemplateRows(
              filter: GameObjectLootTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<GameObjectLootTemplateRepository>()
            .countLootTemplateRows(
              filter: GameObjectLootTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
            ),
      );

  late final _pickpocketLoot =
      FoxyEntityPickerDelegate<BriefPickpocketingLootTemplateEntity>(
        title: FoxyConstMessages.metadataMenuPickpocketingLootTemplateTitle,
        errorLabel:
            FoxyConstMessages.metadataLootPickerLootTemplatesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyConstMessages.metadataLootPickerLootId,
          ),
          FoxyEntityPickerFilter(FoxyConstMessages.metadataItemPickerItemName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerLootId,
            width: 120,
            text: (BriefPickpocketingLootTemplateEntity t) =>
                t.entry.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerItemName,
            cell: (BriefPickpocketingLootTemplateEntity t) {
              if (t.reference != 0) {
                return Builder(
                  builder: (context) => Text(
                    context.t.shared.lootEntityPickerDelegates.reference(
                      '${t.reference}',
                    ),
                  ),
                );
              }
              return Builder(
                builder: (context) => FoxyIconText(
                  iconPath: t.itemIcon,
                  name: t.displayName,
                  nameColor: FoxyTheme.itemQualityColorOf(
                    context,
                    t.itemQuality,
                  ),
                ),
              );
            },
          ),
        ],
        idOf: (BriefPickpocketingLootTemplateEntity t) => t.entry,
        fetch: (page, v) => GetIt.instance
            .get<PickpocketingLootTemplateRepository>()
            .getBriefLootTemplateRows(
              filter: PickpocketingLootTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<PickpocketingLootTemplateRepository>()
            .countLootTemplateRows(
              filter: PickpocketingLootTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
            ),
      );

  late final _referenceLoot =
      FoxyEntityPickerDelegate<BriefReferenceLootTemplateEntity>(
        title: FoxyConstMessages.metadataMenuReferenceLootTemplateTitle,
        errorLabel:
            FoxyConstMessages.metadataLootPickerReferenceLootSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyConstMessages.metadataLootPickerTemplateId,
          ),
          FoxyEntityPickerFilter(FoxyConstMessages.metadataItemPickerItemName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerTemplateId,
            width: 160,
            text: (BriefReferenceLootTemplateEntity t) => t.entry.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerItemName,
            cell: (BriefReferenceLootTemplateEntity t) {
              if (t.reference != 0) {
                return Builder(
                  builder: (context) => Text(
                    context.t.shared.lootEntityPickerDelegates.reference(
                      '${t.reference}',
                    ),
                  ),
                );
              }
              return Builder(
                builder: (context) => FoxyIconText(
                  iconPath: t.itemIcon,
                  name: t.displayName,
                  nameColor: FoxyTheme.itemQualityColorOf(
                    context,
                    t.itemQuality,
                  ),
                ),
              );
            },
          ),
        ],
        idOf: (BriefReferenceLootTemplateEntity t) => t.entry,
        fetch: (page, v) =>
            _referenceLootRepository.getBriefReferenceLootTemplates(
              page: page,
              filter: ReferenceLootTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
            ),
        count: (v) => _referenceLootRepository.countReferenceLootTemplates(
          filter: ReferenceLootTemplateFilter(
            entry: v.integer(0),
            name: v.text(1),
          ),
        ),
      );

  late final _skinningLoot =
      FoxyEntityPickerDelegate<BriefSkinningLootTemplateEntity>(
        title: FoxyConstMessages.metadataMenuSkinningLootTemplateTitle,
        errorLabel:
            FoxyConstMessages.metadataLootPickerLootTemplatesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyConstMessages.metadataLootPickerLootId,
          ),
          FoxyEntityPickerFilter(FoxyConstMessages.metadataItemPickerItemName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerLootId,
            width: 120,
            text: (BriefSkinningLootTemplateEntity t) => t.entry.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyConstMessages.metadataLootPickerItemName,
            cell: (BriefSkinningLootTemplateEntity t) {
              if (t.reference != 0) {
                return Builder(
                  builder: (context) => Text(
                    context.t.shared.lootEntityPickerDelegates.reference(
                      '${t.reference}',
                    ),
                  ),
                );
              }
              return Builder(
                builder: (context) => FoxyIconText(
                  iconPath: t.itemIcon,
                  name: t.displayName,
                  nameColor: FoxyTheme.itemQualityColorOf(
                    context,
                    t.itemQuality,
                  ),
                ),
              );
            },
          ),
        ],
        idOf: (BriefSkinningLootTemplateEntity t) => t.entry,
        fetch: (page, v) => GetIt.instance
            .get<SkinningLootTemplateRepository>()
            .getBriefLootTemplateRows(
              filter: SkinningLootTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<SkinningLootTemplateRepository>()
            .countLootTemplateRows(
              filter: SkinningLootTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
            ),
      );

  late final _referenceLootRepository = GetIt.instance
      .get<ReferenceLootTemplateRepository>();

  late final _disenchantLootRepository = GetIt.instance
      .get<DisenchantLootTemplateRepository>();

  LootEntityPickerDelegates._();
}
