import 'package:foxy/feature/game_data/spell/entity/skill_costs_data_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_line_category_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_line_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_tiers_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_cast_time_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_duration_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_focus_object_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_icon_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_item_enchantment_condition_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_item_enchantment_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_range_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/talent_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/talent_tab_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_costs_data_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_line_category_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_line_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_tiers_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_cast_time_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_duration_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_focus_object_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_icon_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_item_enchantment_condition_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_item_enchantment_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_range_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/talent_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/talent_tab_repository.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';

/// Entity picker delegates for the `spell` game-data domain.
class SpellEntityPickerDelegates {
  static final instance = SpellEntityPickerDelegates._();

  static FoxyEntityPickerDelegate<BriefSkillCostsDataEntity>
  get skillCostsData => instance._skillCostsData;

  static FoxyEntityPickerDelegate<BriefSkillLineEntity> get skillLine =>
      instance._skillLine;

  static FoxyEntityPickerDelegate<BriefSkillLineCategoryEntity>
  get skillLineCategory => instance._skillLineCategory;

  static FoxyEntityPickerDelegate<BriefSkillTiersEntity> get skillTiers =>
      instance._skillTiers;

  static FoxyEntityPickerDelegate<BriefSpellEntity> get spell =>
      instance._spell;

  static FoxyEntityPickerDelegate<BriefSpellCastTimeEntity> get spellCastTime =>
      instance._spellCastTime;

  static FoxyEntityPickerDelegate<BriefSpellDurationEntity> get spellDuration =>
      instance._spellDuration;

  static FoxyEntityPickerDelegate<BriefSpellFocusObjectEntity>
  get spellFocusObject => instance._spellFocusObject;

  static FoxyEntityPickerDelegate<BriefSpellIconEntity> get spellIcon =>
      instance._spellIcon;

  static FoxyEntityPickerDelegate<BriefSpellItemEnchantmentEntity>
  get spellItemEnchantment => instance._spellItemEnchantment;

  static FoxyEntityPickerDelegate<BriefSpellItemEnchantmentConditionEntity>
  get spellItemEnchantmentCondition => instance._spellItemEnchantmentCondition;

  static FoxyEntityPickerDelegate<BriefSpellRangeEntity> get spellRange =>
      instance._spellRange;

  static FoxyEntityPickerDelegate<BriefTalentEntity> get talent =>
      instance._talent;

  static FoxyEntityPickerDelegate<BriefTalentTabEntity> get talentTab =>
      instance._talentTab;

  late final _skillCostsData =
      FoxyEntityPickerDelegate<BriefSkillCostsDataEntity>(
        title: FoxyMetadataMessages.skillRaceClassInfoSkillCostIndex,
        errorLabel: FoxyMetadataMessages.spellPickerSkillCostsSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMetadataMessages.creaturePickerId),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.creaturePickerId,
            width: 120,
            text: (BriefSkillCostsDataEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.spellPickerCostId,
            width: 120,
            text: (BriefSkillCostsDataEntity t) => t.skillCostsId.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.spellPickerSkillCosts,
            text: (BriefSkillCostsDataEntity t) =>
                '${t.cost0} / ${t.cost1} / ${t.cost2}',
          ),
        ],
        idOf: (BriefSkillCostsDataEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<SkillCostsDataRepository>()
            .getBriefSkillCostsDatas(
              filter: SkillCostsDataFilter(id: v.integer(0)),
              page: page,
            ),
        count: (v) =>
            GetIt.instance.get<SkillCostsDataRepository>().countSkillCostsDatas(
              filter: SkillCostsDataFilter(id: v.integer(0)),
            ),
      );

  late final _skillLine = FoxyEntityPickerDelegate<BriefSkillLineEntity>(
    title: FoxyMetadataMessages.menuSkillLineTitle,
    errorLabel: FoxyMetadataMessages.spellPickerSkillLinesSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataMessages.spellPickerSkillsLineId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataMessages.spellPickerSkillsLineName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerId,
        width: 120,
        text: (BriefSkillLineEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerName,
        cell: (BriefSkillLineEntity t) =>
            FoxyIconText(iconPath: t.textureFilename, name: t.displayName),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.spellPickerCategory,
        width: 120,
        text: (BriefSkillLineEntity t) =>
            t.displayCategoryName.isEmpty ? '-' : t.displayCategoryName,
      ),
    ],
    idOf: (BriefSkillLineEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<SkillLineRepository>().getBriefSkillLines(
          page: page,
          filter: SkillLineFilter(id: v.integer(0), name: v.text(1)),
        ),
    count: (v) => GetIt.instance.get<SkillLineRepository>().countSkillLines(
      filter: SkillLineFilter(id: v.integer(0), name: v.text(1)),
    ),
  );

  late final _skillLineCategory =
      FoxyEntityPickerDelegate<BriefSkillLineCategoryEntity>(
        title: FoxyMetadataMessages.spellPickerSkillsLineClassification,
        errorLabel:
            FoxyMetadataMessages.spellPickerSkillLineCategoriesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataMessages.itemPickerCategoryId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataMessages.itemPickerCategoryName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.creaturePickerId,
            width: 120,
            text: (BriefSkillLineCategoryEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.creaturePickerName,
            text: (BriefSkillLineCategoryEntity t) => t.nameLangZhCN,
          ),
        ],
        idOf: (BriefSkillLineCategoryEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<SkillLineCategoryRepository>()
            .getBriefSkillLineCategories(
              page: page,
              filter: SkillLineCategoryFilter(
                id: v.integer(0),
                name: v.text(1),
              ),
            ),
        count: (v) => GetIt.instance
            .get<SkillLineCategoryRepository>()
            .countSkillLineCategories(
              filter: SkillLineCategoryFilter(
                id: v.integer(0),
                name: v.text(1),
              ),
            ),
      );

  late final _skillTiers = FoxyEntityPickerDelegate<BriefSkillTiersEntity>(
    title: FoxyMetadataMessages.skillRaceClassInfoSkillTierId,
    errorLabel: FoxyMetadataMessages.spellPickerSkillRanksSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataMessages.creaturePickerId),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerId,
        width: 120,
        text: (BriefSkillTiersEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.spellPickerValue,
        text: (BriefSkillTiersEntity t) =>
            '${t.value0} / ${t.value1} / ${t.value2} / ${t.value3}',
      ),
    ],
    idOf: (BriefSkillTiersEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<SkillTiersRepository>().getBriefSkillTiers(
          filter: SkillTiersFilter(id: v.integer(0)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<SkillTiersRepository>().countAllSkillTiers(
      filter: SkillTiersFilter(id: v.integer(0)),
    ),
  );

  late final _spell = FoxyEntityPickerDelegate<BriefSpellEntity>(
    title: FoxyMetadataMessages.menuSpellTitle,
    errorLabel: FoxyMetadataMessages.spellPickerSpellsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataMessages.creaturePickerId),
      FoxyEntityPickerFilter(FoxyMetadataMessages.creaturePickerName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerId,
        width: 120,
        text: (BriefSpellEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerName,
        width: 200,
        cell: (BriefSpellEntity t) =>
            FoxyIconText(iconPath: t.textureFilename, name: t.displayName),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.spellPickerSubname,
        width: 120,
        text: (BriefSpellEntity t) => t.displaySubtext,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.itemPickerDescription,
        text: (BriefSpellEntity t) => t.displayDescription,
      ),
    ],
    idOf: (BriefSpellEntity t) => t.id,
    fetch: (page, v) async {
      final repo = GetIt.instance.get<SpellRepository>();
      final filter = SpellFilter(
        id: v.integer(0),
        name: v.text(1).isEmpty ? '' : v.text(1),
      );
      return repo.getBriefSpells(page: page, filter: filter);
    },
    count: (v) {
      final repo = GetIt.instance.get<SpellRepository>();
      final filter = SpellFilter(
        id: v.integer(0),
        name: v.text(1).isEmpty ? '' : v.text(1),
      );
      return repo.countSpells(filter: filter);
    },
  );

  late final _spellCastTime =
      FoxyEntityPickerDelegate<BriefSpellCastTimeEntity>(
        title: FoxyMetadataMessages.spellCastingTimeIndex,
        errorLabel: FoxyMetadataMessages.spellPickerCastTimesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataMessages.spellPickerCastTimeId,
          ),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.creaturePickerId,
            width: 120,
            text: (BriefSpellCastTimeEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.spellPickerBaseTime,
            width: 120,
            text: (BriefSpellCastTimeEntity t) => t.base.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.spellPickerPerLevelTime,
            width: 120,
            text: (BriefSpellCastTimeEntity t) => t.perLevel.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.spellPickerMinTime,
            text: (BriefSpellCastTimeEntity t) => t.minimum.toString(),
          ),
        ],
        idOf: (BriefSpellCastTimeEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<SpellCastTimeRepository>()
            .getBriefSpellCastTimes(
              filter: SpellCastTimeFilter(id: v.integer(0)),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<SpellCastTimeRepository>()
            .countSpellCastTimes(filter: SpellCastTimeFilter(id: v.integer(0))),
      );

  late final _spellDuration =
      FoxyEntityPickerDelegate<BriefSpellDurationEntity>(
        title: FoxyMetadataMessages.spellDurationIndex,
        errorLabel: FoxyMetadataMessages.spellPickerDurationsSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataMessages.spellPickerDurationId,
          ),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.creaturePickerId,
            width: 120,
            text: (BriefSpellDurationEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.spellPickerDuration,
            width: 120,
            text: (BriefSpellDurationEntity t) => t.duration.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.spellPickerDurationPerLevel,
            width: 120,
            text: (BriefSpellDurationEntity t) => t.durationPerLevel.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.spellPickerMaxDuration,
            text: (BriefSpellDurationEntity t) => t.maxDuration.toString(),
          ),
        ],
        idOf: (BriefSpellDurationEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<SpellDurationRepository>()
            .getBriefSpellDurations(
              filter: SpellDurationFilter(id: v.integer(0)),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<SpellDurationRepository>()
            .countSpellDurations(filter: SpellDurationFilter(id: v.integer(0))),
      );

  late final _spellFocusObject =
      FoxyEntityPickerDelegate<BriefSpellFocusObjectEntity>(
        title: FoxyMetadataMessages.spellPickerSpellFocusObject,
        errorLabel: FoxyMetadataMessages.spellPickerSpellFocusSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataMessages.spellPickerFocusId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataMessages.creaturePickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('ID'),
            width: 120,
            text: (BriefSpellFocusObjectEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.creaturePickerName,
            text: (BriefSpellFocusObjectEntity row) => row.displayName,
          ),
        ],
        idOf: (BriefSpellFocusObjectEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<SpellFocusObjectRepository>()
            .getBriefSpellFocusObjects(
              page: page,
              filter: SpellFocusObjectFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<SpellFocusObjectRepository>()
            .countSpellFocusObjects(
              filter: SpellFocusObjectFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
      );

  late final _spellIcon = FoxyEntityPickerDelegate<BriefSpellIconEntity>(
    title: FoxyMetadataMessages.skillLineSpellIconId,
    errorLabel: FoxyMetadataMessages.spellPickerIconsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataMessages.spellPickerIconId),
      FoxyEntityPickerFilter(FoxyMetadataMessages.spellPickerFilename),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerId,
        width: 120,
        text: (BriefSpellIconEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.spellPickerIconFile,
        cell: (entity) => FoxyIconText(
          iconPath: entity.textureFilename,
          name: entity.textureFilename,
        ),
      ),
    ],
    idOf: (BriefSpellIconEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<SpellIconRepository>().getBriefSpellIcons(
          filter: SpellIconFilter(id: v.integer(0), name: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<SpellIconRepository>().countSpellIcons(
      filter: SpellIconFilter(id: v.integer(0), name: v.text(1)),
    ),
  );

  late final _spellItemEnchantment =
      FoxyEntityPickerDelegate<BriefSpellItemEnchantmentEntity>(
        title: FoxyMetadataMessages.menuSpellItemEnchantmentTitle,
        errorLabel:
            FoxyMetadataMessages.spellPickerItemEnchantmentsSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMessage.literal('ID')),
          FoxyEntityPickerFilter(FoxyMetadataMessages.creaturePickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('ID'),
            width: 120,
            text: (BriefSpellItemEnchantmentEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMessages.creaturePickerName,
            text: (BriefSpellItemEnchantmentEntity row) => row.nameLangZhCN,
          ),
        ],
        idOf: (BriefSpellItemEnchantmentEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<SpellItemEnchantmentRepository>()
            .getBriefSpellItemEnchantments(
              page: page,
              filter: SpellItemEnchantmentFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<SpellItemEnchantmentRepository>()
            .countSpellItemEnchantments(
              filter: SpellItemEnchantmentFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
      );

  late final _spellItemEnchantmentCondition =
      FoxyEntityPickerDelegate<BriefSpellItemEnchantmentConditionEntity>(
        title: FoxyMetadataMessages.spellItemEnchantmentConditionId,
        errorLabel:
            FoxyMetadataMessages.spellPickerEnchantmentConditionsSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMessage.literal('ID')),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('ID'),
            text: (BriefSpellItemEnchantmentConditionEntity row) =>
                row.id.toString(),
          ),
        ],
        idOf: (BriefSpellItemEnchantmentConditionEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<SpellItemEnchantmentConditionRepository>()
            .getBriefSpellItemEnchantmentConditions(
              page: page,
              filter: SpellItemEnchantmentConditionFilter(
                id: values.integer(0),
              ),
            ),
        count: (values) => GetIt.instance
            .get<SpellItemEnchantmentConditionRepository>()
            .countSpellItemEnchantmentConditions(
              filter: SpellItemEnchantmentConditionFilter(
                id: values.integer(0),
              ),
            ),
      );

  late final _spellRange = FoxyEntityPickerDelegate<BriefSpellRangeEntity>(
    title: FoxyMetadataMessages.spellPickerSkillRange,
    errorLabel: FoxyMetadataMessages.spellPickerRangesSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataMessages.spellPickerRangeId),
      FoxyEntityPickerFilter(FoxyMetadataMessages.spellPickerRangeName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerId,
        width: 120,
        text: (BriefSpellRangeEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerName,
        text: (BriefSpellRangeEntity t) => t.displayNameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.spellPickerMinimalRange,
        width: 120,
        text: (BriefSpellRangeEntity t) => t.rangeMin0.toStringAsFixed(1),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.spellPickerMaximumRange,
        width: 120,
        text: (BriefSpellRangeEntity t) => t.rangeMax0.toStringAsFixed(1),
      ),
    ],
    idOf: (BriefSpellRangeEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<SpellRangeRepository>().getBriefSpellRanges(
          filter: SpellRangeFilter(id: v.integer(0), name: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<SpellRangeRepository>().countSpellRanges(
      filter: SpellRangeFilter(id: v.integer(0), name: v.text(1)),
    ),
  );

  late final _talent = FoxyEntityPickerDelegate<BriefTalentEntity>(
    title: FoxyMetadataMessages.menuTalentTitle,
    errorLabel: FoxyMetadataMessages.spellPickerTalentsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataMessages.spellPickerTalentId),
      FoxyEntityPickerFilter(FoxyMetadataMessages.spellPickerSpellIdOrName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerId,
        width: 120,
        text: (BriefTalentEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.itemPickerMagicName,
        cell: (BriefTalentEntity row) => FoxyIconText(
          iconPath: row.textureFilename,
          name: row.displaySpellName,
        ),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.talentTabId,
        width: 120,
        text: (BriefTalentEntity row) =>
            row.displayTabName.isEmpty ? '-' : row.displayTabName,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.spellPickerLayerColumn,
        width: 120,
        text: (BriefTalentEntity row) => '${row.tierId} / ${row.columnIndex}',
      ),
    ],
    idOf: (BriefTalentEntity row) => row.id,
    fetch: (page, values) =>
        GetIt.instance.get<TalentRepository>().getBriefTalents(
          page: page,
          filter: TalentFilter(id: values.integer(0), spell: values.text(1)),
        ),
    count: (values) => GetIt.instance.get<TalentRepository>().countTalents(
      filter: TalentFilter(id: values.integer(0), spell: values.text(1)),
    ),
  );

  late final _talentTab = FoxyEntityPickerDelegate<BriefTalentTabEntity>(
    title: FoxyMetadataMessages.talentTabId,
    errorLabel: FoxyMetadataMessages.spellPickerTalentTabsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataMessages.spellPickerTalentPageId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataMessages.spellPickerTalentPageName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerId,
        width: 120,
        text: (BriefTalentTabEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.creaturePickerName,
        cell: (BriefTalentTabEntity row) =>
            FoxyIconText(iconPath: row.textureFilename, name: row.nameLangZhCN),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.skillLineAbilityClassMask,
        width: 120,
        text: (BriefTalentTabEntity row) => row.classMask.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.spellPickerCategory,
        width: 120,
        text: (BriefTalentTabEntity row) => row.categoryEnumId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataMessages.spellPickerPageOrder,
        width: 120,
        text: (BriefTalentTabEntity row) => row.orderIndex.toString(),
      ),
    ],
    idOf: (BriefTalentTabEntity row) => row.id,
    fetch: (page, values) =>
        GetIt.instance.get<TalentTabRepository>().getBriefTalentTabs(
          page: page,
          filter: TalentTabFilter(id: values.integer(0), name: values.text(1)),
        ),
    count: (values) =>
        GetIt.instance.get<TalentTabRepository>().countTalentTabs(
          filter: TalentTabFilter(id: values.integer(0), name: values.text(1)),
        ),
  );

  SpellEntityPickerDelegates._();
}
