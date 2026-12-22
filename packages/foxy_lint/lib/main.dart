import 'package:analysis_server_plugin/plugin.dart';
import 'package:analysis_server_plugin/registry.dart';
import 'package:foxy_lint/src/rules/annotation_file_mismatch.dart';
import 'package:foxy_lint/src/rules/avoid_top_level_declarations.dart';
import 'package:foxy_lint/src/rules/class_file_name_match.dart';
import 'package:foxy_lint/src/rules/detail_form_layout.dart';
import 'package:foxy_lint/src/rules/detail_form_standard_copy.dart';
import 'package:foxy_lint/src/rules/detail_page_no_scroll_wrapper.dart';
import 'package:foxy_lint/src/rules/detail_page_standard_record_key.dart';
import 'package:foxy_lint/src/rules/detail_page_use_standard_layout.dart';
import 'package:foxy_lint/src/rules/dialog_filter_bar_use_filter_input.dart';
import 'package:foxy_lint/src/rules/english_comments.dart';
import 'package:foxy_lint/src/rules/english_test_descriptions.dart';
import 'package:foxy_lint/src/rules/entity_scalar_only.dart';
import 'package:foxy_lint/src/rules/foxy_filter_type_match.dart';
import 'package:foxy_lint/src/rules/foxy_form_dialog_layout.dart';
import 'package:foxy_lint/src/rules/foxy_form_dialog_use_save_actions.dart';
import 'package:foxy_lint/src/rules/foxy_ui_naming.dart';
import 'package:foxy_lint/src/rules/layer_dependency_boundary.dart';
import 'package:foxy_lint/src/rules/list_page_use_standard_layout.dart';
import 'package:foxy_lint/src/rules/locale_picker_use_central_delegates.dart';
import 'package:foxy_lint/src/rules/max_form_item_label_width.dart';
import 'package:foxy_lint/src/rules/min_table_column_width.dart';
import 'package:foxy_lint/src/rules/no_bare_shad_badge.dart';
import 'package:foxy_lint/src/rules/no_bare_shad_dialog.dart';
import 'package:foxy_lint/src/rules/no_bare_shad_sonner.dart';
import 'package:foxy_lint/src/rules/no_chinese_throw.dart';
import 'package:foxy_lint/src/rules/no_collection_loops.dart';
import 'package:foxy_lint/src/rules/no_disallowed_button.dart';
import 'package:foxy_lint/src/rules/no_disallowed_state_management.dart';
import 'package:foxy_lint/src/rules/no_flex_in_view.dart';
import 'package:foxy_lint/src/rules/no_inline_banner.dart';
import 'package:foxy_lint/src/rules/no_k_prefixed_static_member.dart';
import 'package:foxy_lint/src/rules/no_letter_spacing.dart';
import 'package:foxy_lint/src/rules/no_linked_detail_delete_action.dart';
import 'package:foxy_lint/src/rules/no_package_src_import.dart';
import 'package:foxy_lint/src/rules/no_page_brightness_branch.dart';
import 'package:foxy_lint/src/rules/no_primary_key_change_guard.dart';
import 'package:foxy_lint/src/rules/no_readonly_in_view.dart';
import 'package:foxy_lint/src/rules/no_redundant_dialog_width_constraint.dart';
import 'package:foxy_lint/src/rules/no_repository_delete_guard.dart';
import 'package:foxy_lint/src/rules/no_sized_box_spacing.dart';
import 'package:foxy_lint/src/rules/no_unapproved_tooltip.dart';
import 'package:foxy_lint/src/rules/picker_field_requires_meaning.dart';
import 'package:foxy_lint/src/rules/primary_key_must_be_editable.dart';
import 'package:foxy_lint/src/rules/repository_no_save.dart';
import 'package:foxy_lint/src/rules/repository_no_transaction.dart';
import 'package:foxy_lint/src/rules/router_menu_in_feature_catalog.dart';
import 'package:foxy_lint/src/rules/router_menu_unique_icons.dart';
import 'package:foxy_lint/src/rules/shad_button_no_style_override.dart';
import 'package:foxy_lint/src/rules/shad_button_use_enabled.dart';
import 'package:foxy_lint/src/rules/shortcut_use_registry.dart';
import 'package:foxy_lint/src/rules/standard_input_placeholder.dart';
import 'package:foxy_lint/src/rules/subtable_use_standard_section.dart';
import 'package:foxy_lint/src/rules/table_standard_confirm_copy.dart';
import 'package:foxy_lint/src/rules/table_use_record_actions_menu.dart';
import 'package:foxy_lint/src/rules/use_foxy_alpha.dart';
import 'package:foxy_lint/src/rules/use_foxy_button_size.dart';
import 'package:foxy_lint/src/rules/use_foxy_color.dart';
import 'package:foxy_lint/src/rules/use_foxy_font_size.dart';
import 'package:foxy_lint/src/rules/use_foxy_font_weight.dart';
import 'package:foxy_lint/src/rules/use_foxy_icon_size.dart';
import 'package:foxy_lint/src/rules/use_foxy_line_height.dart';
import 'package:foxy_lint/src/rules/use_foxy_motion.dart';
import 'package:foxy_lint/src/rules/use_foxy_padding.dart';
import 'package:foxy_lint/src/rules/use_foxy_radius.dart';
import 'package:foxy_lint/src/rules/use_foxy_spacing.dart';
import 'package:foxy_lint/src/rules/view_model_no_router_facade.dart';

/// The plugin entrypoint. The analysis server looks for this top-level
/// `plugin` variable when loading the plugin (Dart 3.10+ analyzer plugin
/// system).
final plugin = _FoxyLintPlugin();

class _FoxyLintPlugin extends Plugin {
  @override
  String get name => 'Foxy lint';

  @override
  void register(PluginRegistry registry) {
    registry
      ..registerWarningRule(AnnotationFileMismatch())
      ..registerWarningRule(AvoidTopLevelDeclarations())
      ..registerWarningRule(ClassFileNameMatch())
      ..registerWarningRule(DetailFormLayout())
      ..registerWarningRule(DetailFormStandardCopy())
      ..registerWarningRule(DetailPageNoScrollWrapper())
      ..registerWarningRule(DetailPageStandardRecordKey())
      ..registerWarningRule(DetailPageUseStandardLayout())
      ..registerWarningRule(DialogFilterBarUseFilterInput())
      ..registerWarningRule(EnglishComments())
      ..registerWarningRule(EnglishTestDescriptions())
      ..registerWarningRule(EntityScalarOnly())
      ..registerWarningRule(FoxyFilterTypeMatch())
      ..registerWarningRule(FoxyFormDialogLayout())
      ..registerWarningRule(FoxyFormDialogUseSaveActions())
      ..registerWarningRule(FoxyUiNaming())
      ..registerWarningRule(LayerDependencyBoundary())
      ..registerWarningRule(ListPageUseStandardLayout())
      ..registerWarningRule(LocalePickerUseCentralDelegates())
      ..registerWarningRule(MaxFormItemLabelWidth())
      ..registerWarningRule(MinTableColumnWidth())
      ..registerWarningRule(NoBareShadBadge())
      ..registerWarningRule(NoBareShadDialog())
      ..registerWarningRule(NoBareShadSonner())
      ..registerWarningRule(NoChineseThrow())
      ..registerWarningRule(NoCollectionLoops())
      ..registerWarningRule(NoDisallowedButton())
      ..registerWarningRule(NoDisallowedStateManagement())
      ..registerWarningRule(NoFlexInView())
      ..registerWarningRule(NoInlineBanner())
      ..registerWarningRule(NoKPrefixedStaticMember())
      ..registerWarningRule(NoLetterSpacing())
      ..registerWarningRule(NoLinkedDetailDeleteAction())
      ..registerWarningRule(NoPackageSrcImport())
      ..registerWarningRule(NoPageBrightnessBranch())
      ..registerWarningRule(NoPrimaryKeyChangeGuard())
      ..registerWarningRule(NoReadOnlyInView())
      ..registerWarningRule(NoRedundantDialogWidthConstraint())
      ..registerWarningRule(NoRepositoryDeleteGuard())
      ..registerWarningRule(NoSizedBoxSpacing())
      ..registerWarningRule(NoUnapprovedTooltip())
      ..registerWarningRule(PickerFieldRequiresMeaning())
      ..registerWarningRule(PrimaryKeyMustBeEditable())
      ..registerWarningRule(RepositoryNoSave())
      ..registerWarningRule(RepositoryNoTransaction())
      ..registerWarningRule(RouterMenuInFeatureCatalog())
      ..registerWarningRule(RouterMenuUniqueIcons())
      ..registerWarningRule(ShadButtonNoStyleOverride())
      ..registerWarningRule(ShadButtonUseEnabled())
      ..registerWarningRule(ShortcutUseRegistry())
      ..registerWarningRule(StandardInputPlaceholder())
      ..registerWarningRule(SubtableUseStandardSection())
      ..registerWarningRule(TableStandardConfirmCopy())
      ..registerWarningRule(TableUseRecordActionsMenu())
      ..registerWarningRule(UseFoxyAlpha())
      ..registerWarningRule(UseFoxyButtonSize())
      ..registerWarningRule(UseFoxyColor())
      ..registerWarningRule(UseFoxyFontSize())
      ..registerWarningRule(UseFoxyFontWeight())
      ..registerWarningRule(UseFoxyIconSize())
      ..registerWarningRule(UseFoxyLineHeight())
      ..registerWarningRule(UseFoxyMotion())
      ..registerWarningRule(UseFoxyPadding())
      ..registerWarningRule(UseFoxyRadius())
      ..registerWarningRule(UseFoxySpacing())
      ..registerWarningRule(ViewModelNoRouterFacade());
  }
}
