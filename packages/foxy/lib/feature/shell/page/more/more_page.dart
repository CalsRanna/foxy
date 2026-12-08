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
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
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
  void Function()? _featureSubscription;

  @override
  Widget build(BuildContext context) {
    final children = [
      FoxyHeader('更多功能'),
      _buildSearch(),
      Expanded(child: _buildGrid()),
    ];
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingMd,
      children: children,
    );
    return Padding(padding: const EdgeInsets.all(16.0), child: column);
  }

  @override
  void dispose() {
    _featureSubscription?.call();
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    viewModel.setFeatures(featureState.allFeatures.value);
    viewModel.initSignals();
    _featureSubscription = featureState.allFeatures.subscribe(
      viewModel.setFeatures,
    );
  }

  Widget _buildCategoryButton(String label, String? value, String? selected) {
    final isSelected = value == selected;
    if (isSelected) {
      return ShadButton.secondary(
        onPressed: () => viewModel.setCategory(value),
        size: ShadButtonSize.sm,
        child: Text(label),
      );
    }
    return ShadButton.ghost(
      onPressed: () => viewModel.setCategory(value),
      size: ShadButtonSize.sm,
      child: Text(label),
    );
  }

  Widget _buildCategoryFilter() {
    return SignalBuilder(
      builder: (_) {
        final selected = viewModel.selectedCategory.value;
        return Row(
          spacing: FoxyTheme.spacingXs,
          children: [
            _buildCategoryButton('全部', null, selected),
            _buildCategoryButton('世界库', 'database', selected),
            _buildCategoryButton('DBC', 'dbc', selected),
          ],
        );
      },
    );
  }

  Widget _buildGrid() {
    return SignalBuilder(
      builder: (_) {
        final groups = FeatureDomain.groupFeatures(
          viewModel.filteredModules.value,
        );
        if (groups.isEmpty) {
          return Center(
            child: Text(
              '没有匹配的模块',
              style: FoxyTheme.of(context).textTheme.muted,
            ),
          );
        }
        final theme = FoxyTheme.of(context);
        return CustomScrollView(
          slivers: [
            for (var i = 0; i < groups.length; i++) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: i == 0 ? 4 : 20,
                    bottom: 10,
                    left: 2,
                  ),
                  child: Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Text(
                        groups[i].domain.label,
                        style: theme.textTheme.h4.copyWith(
                          fontSize: FoxyTheme.fontSizeBody,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${groups[i].features.length}',
                        style: theme.textTheme.muted,
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.only(
                  bottom: i == groups.length - 1 ? 16 : 0,
                ),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 310,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    mainAxisExtent: 126,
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
      placeholder: '搜索模块名称或说明',
      onSubmitted: (_) => viewModel.search(),
    );
    var searchButton = ShadButton(
      onPressed: viewModel.search,
      size: ShadButtonSize.sm,
      child: const Text('查询'),
    );
    var resetButton = ShadButton.ghost(
      onPressed: viewModel.reset,
      size: ShadButtonSize.sm,
      child: const Text('重置'),
    );
    return ShadCard(
      padding: const EdgeInsets.all(16),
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
      RouterMenu.values.byName(module.routerMenu),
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
            feature.isPinned ? LucideIcons.pinOff : LucideIcons.pin,
            size: FoxyTheme.iconSizeMd,
          ),
          onPressed: () => _togglePinned(feature),
          child: Text(feature.isPinned ? '取消固定' : '钉到侧边栏'),
        ),
        ShadContextMenuItem(
          leading: Icon(
            feature.isFavorite ? LucideIcons.starOff : LucideIcons.star,
            size: FoxyTheme.iconSizeMd,
          ),
          onPressed: () => _toggleFavorite(feature),
          child: Text(feature.isFavorite ? '取消收藏' : '收藏到首页'),
        ),
      ],
    );
  }

  Future<void> _toggleFavorite(FeatureEntity feature) async {
    try {
      await featureState.toggleFavorite(feature.id);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('更新收藏状态失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _togglePinned(FeatureEntity feature) async {
    try {
      await featureState.togglePinned(feature.id);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('更新固定状态失败：${FoxyExceptions.message(error)}');
    }
  }
}
