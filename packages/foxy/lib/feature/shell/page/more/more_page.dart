import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_domain.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/shell/page/component/foxy_feature_card.dart';
import 'package:foxy/feature/shell/view_model/more_read_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

@RoutePage()
class MorePage extends StatefulWidget {
  const MorePage({super.key});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  final viewModel = GetIt.instance.get<MoreReadViewModel>();
  final featureState = GetIt.instance.get<FeatureStateViewModel>();
  final routerFacade = GetIt.instance.get<RouterFacade>();

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.all(FoxyTheme.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: FoxyTheme.spacingLg,
        children: [
          _buildSearch(),
          Expanded(child: _buildGrid()),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FoxyPageHeader(
          title: context.t.shell.more.moreFeatures,
          showBottomBorder: true,
        ),
        Expanded(child: content),
      ],
    );
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  Widget _buildCategoryFilter() {
    return SignalBuilder(
      builder: (_) {
        return FoxySegmentedControl<String?>(
          value: viewModel.selectedCategory.value,
          options: [
            FoxySegmentedOption(value: null, label: context.t.shell.more.all),
            FoxySegmentedOption(
              value: 'database',
              label: context.t.shell.more.world,
            ),
            FoxySegmentedOption(value: 'dbc', label: 'DBC'),
          ],
          onChanged: viewModel.setCategory,
        );
      },
    );
  }

  Widget _buildGrid() {
    return SignalBuilder(
      builder: (_) {
        final groups = FeatureDomain.groupFeatures(
          viewModel.filtered(context.t),
        );
        final colors = FoxyTheme.colorsOf(context);
        if (groups.isEmpty) {
          return Center(
            child: Text(
              context.t.shell.more.noMatchingModules,
              style: TextStyle(
                fontSize: FoxyTheme.fontSizeBody,
                color: colors.mutedForeground,
              ),
            ),
          );
        }
        return CustomScrollView(
          slivers: [
            for (var i = 0; i < groups.length; i++) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: i == 0 ? 0 : FoxyTheme.spacingLg,
                    bottom: FoxyTheme.spacingSm,
                    left: FoxyTheme.spacingXs,
                  ),
                  child: Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Text(
                        context.t.resolve(groups[i].domain.label),
                        style: TextStyle(
                          color: colors.foreground,
                          fontSize: FoxyTheme.fontSizeBody,
                          fontWeight: FoxyTheme.fontWeightSemibold,
                        ),
                      ),
                      Text(
                        '${groups[i].features.length}',
                        style: TextStyle(
                          color: colors.mutedForeground,
                          fontSize: FoxyTheme.fontSizeSmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.only(
                  bottom: i == groups.length - 1 ? FoxyTheme.spacingLg : 0,
                ),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 310,
                    crossAxisSpacing: FoxyTheme.spacingMd,
                    mainAxisSpacing: FoxyTheme.spacingMd,
                    mainAxisExtent: 136,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final module = groups[i].features[index];
                    return FoxyFeatureCard(
                      feature: module,
                      onTap: () => _navigateToModule(module),
                      onSecondaryTap: (position) =>
                          _showContextMenu(context, module, position),
                      onTogglePinned: () => _togglePinned(module),
                      onToggleFavorite: () => _toggleFavorite(module),
                    );
                  }, childCount: groups[i].features.length),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildSearch() {
    var searchInput = FoxyStringInput(
      controller: viewModel.searchController,
      placeholder: context.t.shell.more.searchByNameOrDescription,
      onChanged: (_) => viewModel.search(),
      onSubmitted: (_) => viewModel.search(),
    );
    var searchButton = FoxyButton(
      onPressed: viewModel.search,
      child: Text(context.t.common.search),
    );
    var resetButton = FoxyButton.ghost(
      onPressed: viewModel.reset,
      child: Text(context.t.common.reset),
    );
    return ShadCard(
      padding: const EdgeInsets.all(FoxyTheme.spacingLg),
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          SizedBox(width: 300, child: searchInput),
          searchButton,
          resetButton,
          const Spacer(),
          _buildCategoryFilter(),
        ],
      ),
    );
  }

  void _navigateToModule(FeatureEntity module) {
    routerFacade.navigateToMenu(
      module.menu,
      parentMenu: module.isPinned ? null : RouterMenu.more,
    );
  }

  void _showContextMenu(
    BuildContext context,
    FeatureEntity feature,
    Offset position,
  ) {
    FoxyContextMenu.show(
      context: context,
      position: position,
      items: [
        ShadContextMenuItem(
          leading: Icon(
            feature.isPinned
                ? HugeIcons.strokeRoundedPinOff
                : HugeIcons.strokeRoundedPin,
            size: FoxyTheme.iconSizeMd,
          ),
          onPressed: () => _togglePinned(feature),
          child: Text(
            feature.isPinned
                ? context.t.shell.more.unpin
                : context.t.shell.more.pinToSidebar,
          ),
        ),
        ShadContextMenuItem(
          leading: Icon(
            feature.isFavorite
                ? HugeIcons.strokeRoundedStarOff
                : HugeIcons.strokeRoundedStar,
            size: FoxyTheme.iconSizeMd,
          ),
          onPressed: () => _toggleFavorite(feature),
          child: Text(
            feature.isFavorite
                ? context.t.shell.more.removeFromFavorites
                : context.t.shell.more.addToFavorites,
          ),
        ),
      ],
    );
  }

  Future<void> _toggleFavorite(FeatureEntity feature) async {
    try {
      await featureState.toggleFavorite(feature.menu);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.more.updateFavoritesFailed(
          FoxyExceptions.describe(error),
        ),
      );
    }
  }

  Future<void> _togglePinned(FeatureEntity feature) async {
    try {
      await featureState.togglePinned(feature.menu);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.shell.more.updatePinFailed(
          FoxyExceptions.describe(error),
        ),
      );
    }
  }
}
