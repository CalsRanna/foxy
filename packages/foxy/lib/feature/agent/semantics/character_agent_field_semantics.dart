import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';

/// AzerothCore inventory relationships are logical links across schemas.
abstract final class CharacterAgentFieldSemantics {
  static Map<String, Map<String, ColumnSemantics>> forDatabase(
    String database,
  ) => {
    '$database.character_inventory': {
      'guid': ColumnSemantics.reference(
        label: FoxyDefaults.metadataCharacterAgentFieldSemanticsRole,
        reference: ColumnReference(
          table: '$database.characters',
          column: 'guid',
        ),
      ),
      'bag': ColumnSemantics.reference(
        label: FoxyDefaults
            .metadataCharacterAgentFieldSemanticsExamplesOfContainerArticles0Means,
        reference: ColumnReference(
          table: '$database.item_instance',
          column: 'guid',
        ),
      ),
      'item': ColumnSemantics.reference(
        label:
            FoxyDefaults.metadataCharacterAgentFieldSemanticsExamplesOfArticles,
        reference: ColumnReference(
          table: '$database.item_instance',
          column: 'guid',
        ),
      ),
    },
    '$database.item_instance': {
      'itemEntry': const ColumnSemantics.reference(
        label: FoxyDefaults.metadataMenuItemTemplateTitle,
        reference: ColumnReference(table: 'item_template', column: 'entry'),
      ),
      'owner_guid': ColumnSemantics.reference(
        label: FoxyDefaults.metadataCharacterAgentFieldSemanticsOwnerOfGoods,
        reference: ColumnReference(
          table: '$database.characters',
          column: 'guid',
        ),
      ),
    },
  };
}
