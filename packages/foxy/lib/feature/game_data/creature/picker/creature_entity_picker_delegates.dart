import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/entity/brief_waypoint_data_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_display_info_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_immunity_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_movement_info_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_spell_data_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/trainer_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_display_info_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_formation_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_immunity_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_movement_info_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_spell_data_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/trainer_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/waypoint_data_repository.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';

/// Entity picker delegates for the `creature` game-data domain.
class CreatureEntityPickerDelegates {
  static final instance = CreatureEntityPickerDelegates._();
  static final creature = _spawnPicker(leadersOnly: false);
  static final formationLeader = _spawnPicker(leadersOnly: true);

  static FoxyEntityPickerDelegate<BriefCreatureDisplayInfoEntity>
  get creatureDisplayInfo => instance._creatureDisplayInfo;

  static FoxyEntityPickerDelegate<BriefCreatureImmunityEntity>
  get creatureImmunity => instance._creatureImmunity;

  static FoxyEntityPickerDelegate<BriefCreatureMovementInfoEntity>
  get creatureMovementInfo => instance._creatureMovementInfo;

  static FoxyEntityPickerDelegate<BriefCreatureSpellDataEntity>
  get creatureSpellData => instance._creatureSpellData;

  static FoxyEntityPickerDelegate<BriefCreatureTemplateEntity>
  get creatureTemplate => instance._creatureTemplate;

  static FoxyEntityPickerDelegate<BriefTrainerEntity> get trainer =>
      instance._trainer;

  static FoxyEntityPickerDelegate<VendorListSummary> get vendorList =>
      instance._vendorList;

  static FoxyEntityPickerDelegate<BriefWaypointDataEntity> get waypointData =>
      instance._waypointData;

  late final _creatureDisplayInfo =
      FoxyEntityPickerDelegate<BriefCreatureDisplayInfoEntity>(
        title: FoxyDefaults.metadataCreaturePickerBiologicalDisplayInformation,
        errorLabel: FoxyDefaults
            .metadataCreaturePickerCouldNotSearchBiologicalDisplayInformation,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyDefaults.metadataCreaturePickerShowInformationId,
          ),
          FoxyEntityPickerFilter(FoxyDefaults.metadataCreaturePickerModelName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerId,
            width: 120,
            text: (BriefCreatureDisplayInfoEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerModelId,
            width: 120,
            text: (BriefCreatureDisplayInfoEntity t) => t.modelId.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerModelName,
            text: (BriefCreatureDisplayInfoEntity t) => t.modelName,
          ),
        ],
        idOf: (BriefCreatureDisplayInfoEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<CreatureDisplayInfoRepository>()
            .getBriefCreatureDisplayInfos(
              page: page,
              filter: CreatureDisplayInfoFilter(
                id: v.integer(0),
                modelName: v.text(1),
              ),
            ),
        count: (v) => GetIt.instance
            .get<CreatureDisplayInfoRepository>()
            .countCreatureDisplayInfos(
              filter: CreatureDisplayInfoFilter(
                id: v.integer(0),
                modelName: v.text(1),
              ),
            ),
      );

  late final _creatureImmunity =
      FoxyEntityPickerDelegate<BriefCreatureImmunityEntity>(
        title: FoxyDefaults.metadataCreatureTemplateCreatureImmunitiesId,
        errorLabel: FoxyDefaults
            .metadataCreaturePickerCouldNotSearchBioimmunisationConfiguration,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyDefaults.metadataCreaturePickerConfigureId,
          ),
          FoxyEntityPickerFilter(FoxyDefaults.metadataCreaturePickerComment),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerConfigureId,
            width: 120,
            text: (BriefCreatureImmunityEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerASchoolCover,
            width: 120,
            text: (BriefCreatureImmunityEntity t) => t.schoolMask.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerMechanismMask,
            width: 120,
            text: (BriefCreatureImmunityEntity t) => t.mechanicsMask.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerAoeChain,
            width: 120,
            text: (BriefCreatureImmunityEntity t) =>
                '${t.immuneAoE} / ${t.immuneChain}',
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerComment,
            text: (BriefCreatureImmunityEntity t) => t.comment,
          ),
        ],
        idOf: (BriefCreatureImmunityEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<CreatureImmunityRepository>()
            .getBriefCreatureImmunities(
              page: page,
              filter: CreatureImmunityFilter(
                id: v.integer(0),
                comment: v.text(1),
              ),
            ),
        count: (v) => GetIt.instance
            .get<CreatureImmunityRepository>()
            .countCreatureImmunities(
              filter: CreatureImmunityFilter(
                id: v.integer(0),
                comment: v.text(1),
              ),
            ),
      );

  late final _creatureMovementInfo =
      FoxyEntityPickerDelegate<BriefCreatureMovementInfoEntity>(
        title: FoxyDefaults.metadataCreatureTemplateMovementId,
        errorLabel: FoxyDefaults
            .metadataCreaturePickerCouldNotSearchBiomobileInformation,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyDefaults.metadataCreaturePickerId),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerId,
            width: 120,
            text: (BriefCreatureMovementInfoEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerSmoothToChaseSpeed,
            text: (BriefCreatureMovementInfoEntity t) =>
                t.smoothFacingChaseRate.toString(),
          ),
        ],
        idOf: (BriefCreatureMovementInfoEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<CreatureMovementInfoRepository>()
            .getBriefCreatureMovementInfos(
              page: page,
              filter: CreatureMovementInfoFilter(id: v.integer(0)),
            ),
        count: (v) => GetIt.instance
            .get<CreatureMovementInfoRepository>()
            .countCreatureMovementInfos(
              filter: CreatureMovementInfoFilter(id: v.integer(0)),
            ),
      );

  late final _creatureSpellData =
      FoxyEntityPickerDelegate<BriefCreatureSpellDataEntity>(
        title: FoxyDefaults.metadataCreaturePickerPetSkills,
        errorLabel: FoxyDefaults.metadataCreaturePickerCouldNotSearchPetSkills,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyDefaults.metadataCreaturePickerId),
          FoxyEntityPickerFilter(FoxyDefaults.metadataCreaturePickerSkillsName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerId,
            width: 120,
            text: (BriefCreatureSpellDataEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerSkill0,
            cell: (BriefCreatureSpellDataEntity t) => _buildSpellSlot(
              spellId: t.spells0,
              spellName: t.spellName1,
              textureFilename: t.textureFilename1,
            ),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerSkill1,
            cell: (BriefCreatureSpellDataEntity t) => _buildSpellSlot(
              spellId: t.spells1,
              spellName: t.spellName2,
              textureFilename: t.textureFilename2,
            ),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerSkill2,
            cell: (BriefCreatureSpellDataEntity t) => _buildSpellSlot(
              spellId: t.spells2,
              spellName: t.spellName3,
              textureFilename: t.textureFilename3,
            ),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerSkill3,
            cell: (BriefCreatureSpellDataEntity t) => _buildSpellSlot(
              spellId: t.spells3,
              spellName: t.spellName4,
              textureFilename: t.textureFilename4,
            ),
          ),
        ],
        idOf: (BriefCreatureSpellDataEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<CreatureSpellDataRepository>()
            .getBriefCreatureSpellDatas(
              filter: CreatureSpellDataFilter(
                id: v.integer(0),
                spell: v.text(1),
              ),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<CreatureSpellDataRepository>()
            .countCreatureSpellDatas(
              filter: CreatureSpellDataFilter(
                id: v.integer(0),
                spell: v.text(1),
              ),
            ),
      );

  late final _creatureTemplate =
      FoxyEntityPickerDelegate<BriefCreatureTemplateEntity>(
        title: FoxyDefaults.metadataMenuCreatureTemplateTitle,
        errorLabel:
            FoxyDefaults.metadataCreaturePickerCouldNotSearchCreatureTemplate,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyDefaults.metadataCreaturePickerId),
          FoxyEntityPickerFilter(FoxyDefaults.metadataCreaturePickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerId,
            width: 120,
            text: (BriefCreatureTemplateEntity t) => t.entry.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerName,
            text: (BriefCreatureTemplateEntity t) => t.displayName,
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerLevel,
            width: 120,
            text: (BriefCreatureTemplateEntity t) =>
                '${t.minLevel} / ${t.maxLevel}',
          ),
        ],
        idOf: (BriefCreatureTemplateEntity t) => t.entry,
        fetch: (page, v) => GetIt.instance
            .get<CreatureTemplateRepository>()
            .getBriefCreatureTemplates(
              page: page,
              filter: CreatureTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
            ),
        count: (v) => GetIt.instance
            .get<CreatureTemplateRepository>()
            .countCreatureTemplates(
              filter: CreatureTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
            ),
      );

  late final _trainer = FoxyEntityPickerDelegate<BriefTrainerEntity>(
    title: FoxyDefaults.metadataMenuTrainerTitle,
    errorLabel: FoxyDefaults.metadataCreaturePickerCouldNotSearchTrainer,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyDefaults.metadataCreaturePickerId),
      FoxyEntityPickerFilter(FoxyDefaults.metadataCreaturePickerTribute),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerId,
        width: 120,
        text: (BriefTrainerEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerType,
        width: 140,
        cell: (BriefTrainerEntity t) => Builder(
          builder: (context) => Text(context.t.definition(t.typeLabel)),
        ),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerTribute,
        text: (BriefTrainerEntity t) => t.displayGreeting,
      ),
    ],
    idOf: (BriefTrainerEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<TrainerRepository>().getBriefTrainers(
          filter: TrainerFilter(id: v.integer(0), greeting: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<TrainerRepository>().countTrainers(
      filter: TrainerFilter(id: v.integer(0), greeting: v.text(1)),
    ),
  );

  late final _vendorList = FoxyEntityPickerDelegate<VendorListSummary>(
    title: FoxyDefaults.metadataCreaturePickerListOfCommodities,
    errorLabel:
        FoxyDefaults.metadataCreaturePickerCouldNotSearchListOfCommodities,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyDefaults.metadataCreaturePickerListId),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerListId,
        width: 160,
        text: (VendorListSummary t) => t.entry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerRecords,
        text: (VendorListSummary t) => t.rows.toString(),
      ),
    ],
    idOf: (VendorListSummary t) => t.entry,
    fetch: (page, v) => GetIt.instance
        .get<NpcVendorRepository>()
        .getVendorLists(page: page, entry: v.integer(0)),
    count: (v) => GetIt.instance.get<NpcVendorRepository>().countVendorLists(
      entry: v.integer(0),
    ),
  );

  late final _waypointData = FoxyEntityPickerDelegate<BriefWaypointDataEntity>(
    title: FoxyDefaults.metadataCreatureAddonPathId,
    errorLabel: FoxyDefaults.metadataCreaturePickerCouldNotSearchPath,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyDefaults.metadataCreaturePickerPathId),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerPathId,
        width: 160,
        text: (BriefWaypointDataEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerPathPoints,
        text: (BriefWaypointDataEntity t) => t.points.toString(),
      ),
    ],
    idOf: (BriefWaypointDataEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<WaypointDataRepository>().getBriefWaypointDatas(
          page: page,
          filter: WaypointDataFilter(id: v.integer(0)),
        ),
    count: (v) => GetIt.instance
        .get<WaypointDataRepository>()
        .countWaypointDatas(filter: WaypointDataFilter(id: v.integer(0))),
  );

  CreatureEntityPickerDelegates._();

  static Widget _buildSpellSlot({
    required int spellId,
    required String spellName,
    required String textureFilename,
  }) {
    final name = spellName.trim();
    final iconPath = textureFilename.trim();
    if (spellId == 0 && name.isEmpty && iconPath.isEmpty) {
      return const SizedBox.shrink();
    }
    final displayName = name.isNotEmpty
        ? name
        : (spellId != 0 ? '#$spellId' : '');
    if (iconPath.isEmpty && name.isEmpty) {
      return Text(displayName);
    }
    return FoxyIconText(iconPath: iconPath, name: displayName);
  }

  static FoxyEntityPickerDelegate<BriefCreatureEntity> _spawnPicker({
    required bool leadersOnly,
  }) {
    CreatureFilter filter(FoxyEntityPickerValues values) =>
        CreatureFilter(guid: values.integer(0), templateName: values.text(1));

    return FoxyEntityPickerDelegate<BriefCreatureEntity>(
      title: leadersOnly
          ? FoxyDefaults.metadataCreaturePickerCaptainOfFormation
          : FoxyDefaults.metadataMenuCreatureTitle,
      errorLabel:
          FoxyDefaults.metadataCreaturePickerCouldNotSearchCreatureSpawn,
      filters: const [
        FoxyEntityPickerFilter.integer('GUID'),
        FoxyEntityPickerFilter(FoxyDefaults.metadataCreaturePickerTemplateName),
      ],
      columns: [
        FoxyEntityPickerColumn(
          header: 'GUID',
          width: 120,
          text: (spawn) => spawn.guid.toString(),
        ),
        FoxyEntityPickerColumn(
          header: FoxyDefaults.metadataCreaturePickerTemplateName,
          text: (spawn) =>
              spawn.templateName.isEmpty ? '-' : spawn.templateName,
        ),
        FoxyEntityPickerColumn(
          header: FoxyDefaults.metadataCreatureMapId,
          width: 120,
          text: (spawn) => spawn.mapId.toString(),
        ),
        FoxyEntityPickerColumn(
          header: FoxyDefaults.metadataCreaturePickerCoordinatesXYZ,
          text: (spawn) =>
              '${spawn.positionX.toStringAsFixed(2)}, '
              '${spawn.positionY.toStringAsFixed(2)}, '
              '${spawn.positionZ.toStringAsFixed(2)}',
        ),
      ],
      idOf: (spawn) => spawn.guid,
      fetch: (page, v) => leadersOnly
          ? GetIt.instance.get<CreatureFormationRepository>().getLeaders(
              v.integer(0),
              v.text(1),
              page,
            )
          : GetIt.instance.get<CreatureRepository>().getBriefCreatures(
              page: page,
              filter: filter(v),
            ),
      count: (v) => leadersOnly
          ? GetIt.instance.get<CreatureFormationRepository>().countLeaders(
              v.integer(0),
              v.text(1),
            )
          : GetIt.instance.get<CreatureRepository>().countCreatures(
              filter: filter(v),
            ),
    );
  }
}
