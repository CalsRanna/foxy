import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/shell/use_case/global_entity_search_use_case.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

typedef QuickJumpEntitySearch = Future<QuickJumpEntitySearchPage> Function(
  String query, {
  List<RouterMenu>? types,
  Map<RouterMenu, int> offsetByMenu,
});

/// Command-palette dialog for jumping directly to any desktop module or
/// persisted game entity detail page.
class QuickJumpDialog extends StatefulWidget {
  static const defaultEntitySearchDebounce = Duration(milliseconds: 220);

  final List<FeatureEntity> features;
  final RouterMenu activeMenu;
  final void Function(RouterMenu menu, {RouterMenu? parentMenu}) onSelect;
  final QuickJumpEntitySearch? onSearchEntities;
  final void Function(QuickJumpEntityEntry entry)? onSelectEntity;
  final Duration entitySearchDebounce;

  const QuickJumpDialog({
    super.key,
    required this.features,
    required this.activeMenu,
    required this.onSelect,
    this.onSearchEntities,
    this.onSelectEntity,
    this.entitySearchDebounce = defaultEntitySearchDebounce,
  });

  @override
  State<QuickJumpDialog> createState() => _QuickJumpDialogState();
}

/// Resolved entity search hit rendered inside [QuickJumpDialog].
final class QuickJumpEntityEntry {
  final int id;
  final RouterMenu menu;
  final PageRouteInfo route;
  final FoxyMessage typeLabel;
  final String title;
  final String subtitle;

  const QuickJumpEntityEntry({
    required this.id,
    required this.menu,
    required this.route,
    required this.typeLabel,
    required this.title,
    required this.subtitle,
  });
}

/// Page of resolved entity search hits returned to [QuickJumpDialog].
final class QuickJumpEntitySearchPage {
  final List<QuickJumpEntityEntry> entries;
  final Set<RouterMenu> hasMoreMenus;

  const QuickJumpEntitySearchPage({
    required this.entries,
    this.hasMoreMenus = const {},
  });
}

class _QuickJumpDialogState extends State<QuickJumpDialog> {
  static const _itemExtent = 56.0;
  static const _listVerticalPadding = FoxyTheme.spacingSm;

  final _queryController = TextEditingController();
  final _scrollController = ScrollController();
  late final _inputFocusNode = FocusNode(onKeyEvent: _handleKeyEvent);
  late List<_QuickJumpModuleEntry> _allModules;
  late List<_QuickJumpModuleEntry> _filteredModules;
  List<QuickJumpEntityEntry> _entityEntries = const [];
  Set<RouterMenu> _hasMoreMenus = const {};
  String _activeEntityQuery = '';
  Timer? _debounceTimer;
  var _searchToken = 0;
  var _searchingEntities = false;
  var _loadingMore = false;
  var _entitySearchFailed = false;
  Offset? _lastHoverPosition;
  var _selectedIndex = 0;
  var _submitted = false;

  bool get _canLoadMore =>
      _entitySearchEnabled && !_searchingEntities && _hasMoreMenus.isNotEmpty;

  bool get _entitySearchEnabled => widget.onSearchEntities != null;

  int get _totalItemCount =>
      _filteredModules.length + _entityEntries.length + (_canLoadMore ? 1 : 0);

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;

    final topOffset = (MediaQuery.sizeOf(context).height * 0.12).clamp(
      24.0,
      96.0,
    );

    return Padding(
      padding: EdgeInsets.only(top: topOffset),
      child: Focus(
        onKeyEvent: _handleKeyEvent,
        // Command palette uses custom chrome instead of FoxyDialog.
        // ignore: foxy_lint/no_bare_shad_dialog
        child: ShadDialog(
          alignment: Alignment.topCenter,
          scrollable: false,
          constraints: DialogUtil.constraints(context),
          padding: EdgeInsets.zero,
          gap: 0,
          removeBorderRadiusWhenTiny: false,
          closeIcon: const SizedBox.shrink(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSearchHeader(colors),
              const Divider(height: 1),
              Flexible(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxHeight: DialogContentHeight.large,
                  ),
                  child: _buildBody(context, colors),
                ),
              ),
              const Divider(height: 1),
              _buildFooter(colors),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _allModules = _buildModuleEntries(widget.features, context.t);
    final query = _queryController.text.trim().toLowerCase();
    _filteredModules = query.isEmpty
        ? _allModules
        : _filterAndRank(_allModules, query);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _inputFocusNode.dispose();
    _queryController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildBody(BuildContext context, FoxyColorScheme colors) {
    if (_totalItemCount == 0) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacing2xl),
        child: Center(
          child: _searchingEntities
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    const FoxyLoadingIndicator(size: FoxyTheme.iconSizeSm),
                    Text(
                      context.t.shell.quickJumpDialog.searchingEntity,
                      style: TextStyle(
                        fontSize: FoxyTheme.fontSizeBody,
                        color: colors.mutedForeground,
                      ),
                    ),
                  ],
                )
              : Text(
                  _emptyMessage(),
                  style: TextStyle(
                    fontSize: FoxyTheme.fontSizeBody,
                    color: colors.mutedForeground,
                  ),
                ),
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: _listVerticalPadding),
      itemExtent: _itemExtent,
      itemCount: _totalItemCount,
      itemBuilder: (context, index) {
        if (index < _filteredModules.length) {
          return _buildModuleItem(context, _filteredModules[index], index);
        }
        final entityIndex = index - _filteredModules.length;
        if (entityIndex < _entityEntries.length) {
          return _buildEntityItem(context, _entityEntries[entityIndex], index);
        }
        return _buildLoadMoreItem(context, index);
      },
    );
  }

  Widget _buildEntityItem(
    BuildContext context,
    QuickJumpEntityEntry entry,
    int index,
  ) {
    final colors = FoxyTheme.colorsOf(context);
    final selected = index == _selectedIndex;
    final typeLabel = context.t.resolve(entry.typeLabel);

    return _buildSelectableRow(
      context: context,
      index: index,
      selected: selected,
      semanticLabel: '$typeLabel ${entry.title}',
      onTap: () => _selectEntityEntry(entry),
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Icon(
            entry.menu.icon,
            size: FoxyTheme.iconSizeMd,
            color: selected ? colors.primary : colors.mutedForeground,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingXs,
              children: [
                Text(
                  entry.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: FoxyTheme.fontSizeBody,
                    fontWeight: FoxyTheme.fontWeightMedium,
                    height: FoxyTheme.lineHeightCompact,
                    color: colors.foreground,
                  ),
                ),
                if (entry.subtitle.isNotEmpty)
                  Text(
                    entry.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: FoxyTheme.fontSizeSmall,
                      height: FoxyTheme.lineHeightCompact,
                      color: colors.mutedForeground,
                    ),
                  ),
              ],
            ),
          ),
          FoxyBadge.tinted(
            typeLabel,
            color: colors.primary,
            size: FoxyBadgeSize.compact,
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(FoxyColorScheme colors) {
    final hintStyle = TextStyle(
      fontSize: FoxyTheme.fontSizeSmall,
      color: colors.mutedForeground,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingLg,
        vertical: FoxyTheme.spacingSm,
      ),
      child: Row(
        spacing: FoxyTheme.spacingLg,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingXs,
            children: [
              const FoxyKbd('↑↓'),
              Text(context.t.common.select, style: hintStyle),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingXs,
            children: [
              const FoxyKbd('↵'),
              Text(context.t.shell.quickJumpDialog.goTo, style: hintStyle),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingXs,
            children: [
              const FoxyKbd('Esc'),
              Text(context.t.common.close, style: hintStyle),
            ],
          ),
          const Spacer(),
          Text(_footerSummary(), style: hintStyle),
        ],
      ),
    );
  }

  Widget _buildLoadMoreItem(BuildContext context, int index) {
    final colors = FoxyTheme.colorsOf(context);
    final selected = index == _selectedIndex;
    final subtitle = context.t.shell.quickJumpDialog.findMoreMatchingRecords;

    return _buildSelectableRow(
      context: context,
      index: index,
      selected: selected,
      semanticLabel: _loadingMore
          ? context.t.shell.quickJumpDialog.loadingMore
          : context.t.shell.quickJumpDialog.moreQuery,
      onTap: _loadMoreEntities,
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          if (_loadingMore)
            const FoxyLoadingIndicator(size: FoxyTheme.iconSizeSm)
          else
            Icon(
              HugeIcons.strokeRoundedChevronsDown,
              size: FoxyTheme.iconSizeMd,
              color: selected ? colors.primary : colors.mutedForeground,
            ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingXs,
              children: [
                Text(
                  _loadingMore
                      ? context.t.shell.quickJumpDialog.loadingMoreWithEllipsis
                      : context.t.shell.quickJumpDialog.moreQuery,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: FoxyTheme.fontSizeBody,
                    fontWeight: FoxyTheme.fontWeightMedium,
                    height: FoxyTheme.lineHeightCompact,
                    color: colors.primary,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: FoxyTheme.fontSizeSmall,
                    height: FoxyTheme.lineHeightCompact,
                    color: colors.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleItem(
    BuildContext context,
    _QuickJumpModuleEntry entry,
    int index,
  ) {
    final colors = FoxyTheme.colorsOf(context);
    final selected = index == _selectedIndex;
    final isCurrent = entry.menu == widget.activeMenu;

    return _buildSelectableRow(
      context: context,
      index: index,
      selected: selected,
      semanticLabel: entry.title,
      onTap: () => _selectModuleEntry(entry),
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Icon(
            entry.menu.icon,
            size: FoxyTheme.iconSizeMd,
            color: selected || isCurrent
                ? colors.primary
                : colors.mutedForeground,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingXs,
              children: [
                Text(
                  entry.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: FoxyTheme.fontSizeBody,
                    fontWeight: FoxyTheme.fontWeightMedium,
                    height: FoxyTheme.lineHeightCompact,
                    color: colors.foreground,
                  ),
                ),
                if (entry.subtitle.isNotEmpty)
                  Text(
                    entry.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: FoxyTheme.fontSizeSmall,
                      height: FoxyTheme.lineHeightCompact,
                      color: colors.mutedForeground,
                    ),
                  ),
              ],
            ),
          ),
          if (entry.category.isNotEmpty)
            FoxyBadge.neutral(
              entry.category.toUpperCase(),
              foregroundColor: colors.mutedForeground,
              size: FoxyBadgeSize.compact,
            ),
          if (isCurrent)
            Text(
              context.t.shell.quickJumpDialog.current,
              style: TextStyle(
                fontSize: FoxyTheme.fontSizeSmall,
                fontWeight: FoxyTheme.fontWeightMedium,
                color: colors.primary,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSearchHeader(FoxyColorScheme colors) {
    final placeholder = _entitySearchEnabled
        ? context.t.shell.quickJumpDialog.searchPlaceholder
        : context.t.shell.quickJumpDialog.searchByNameOrIdentifier;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingMd,
        vertical: FoxyTheme.spacingSm,
      ),
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Icon(
            HugeIcons.strokeRoundedSearch01,
            size: FoxyTheme.iconSizeMd,
            color: colors.mutedForeground,
          ),
          Expanded(
            child: ShadInput(
              controller: _queryController,
              focusNode: _inputFocusNode,
              autofocus: true,
              placeholder: Text(placeholder),
              decoration: const ShadDecoration(
                border: ShadBorder.none,
                focusedBorder: ShadBorder.none,
                secondaryFocusedBorder: ShadBorder.none,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: FoxyTheme.spacingXs,
                vertical: FoxyTheme.spacingSm,
              ),
              onChanged: _onQueryChanged,
              onSubmitted: (_) => _confirmSelection(),
            ),
          ),
          if (_searchingEntities)
            const FoxyLoadingIndicator(size: FoxyTheme.iconSizeSm),
        ],
      ),
    );
  }

  Widget _buildSelectableRow({
    required BuildContext context,
    required int index,
    required bool selected,
    required String semanticLabel,
    required VoidCallback onTap,
    required Widget child,
  }) {
    final colors = FoxyTheme.colorsOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingSm,
        vertical: FoxyTheme.spacingXs,
      ),
      child: Semantics(
        button: true,
        selected: selected,
        label: semanticLabel,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onHover: (event) {
            if (event.delta == Offset.zero) return;
            if (_lastHoverPosition == event.position) return;
            _lastHoverPosition = event.position;
            if (_selectedIndex != index) {
              setState(() => _selectedIndex = index);
            }
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: FoxyTheme.spacingMd,
              ),
              decoration: BoxDecoration(
                color: selected ? colors.accent : FoxyTheme.transparent,
                borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  void _confirmSelection() {
    if (_totalItemCount == 0) return;
    final index = _selectedIndex.clamp(0, _totalItemCount - 1);
    if (index < _filteredModules.length) {
      _selectModuleEntry(_filteredModules[index]);
      return;
    }
    final entityIndex = index - _filteredModules.length;
    if (entityIndex < _entityEntries.length) {
      _selectEntityEntry(_entityEntries[entityIndex]);
      return;
    }
    unawaited(_loadMoreEntities());
  }

  String _emptyMessage() {
    if (!_entitySearchEnabled) {
      return context.t.shell.quickJumpDialog.noMatchingModules;
    }
    final trimmed = _queryController.text.trim();
    if (_entitySearchFailed) {
      return context.t.shell.quickJumpDialog.emptyMessage;
    }
    if (trimmed.isNotEmpty &&
        !GlobalEntitySearchUseCase.shouldSearch(trimmed)) {
      return context.t.shell.quickJumpDialog.noModulesEntitySearchHint(
        '${GlobalEntitySearchUseCase.minAsciiQueryLength}',
      );
    }
    return context.t.shell.quickJumpDialog.noMatchingModulesOrEntities;
  }

  String _footerSummary() {
    if (_searchingEntities) {
      if (_filteredModules.isNotEmpty) {
        return context.t.shell.quickJumpDialog.footerSummary(
          '${_filteredModules.length}',
        );
      }
      return context.t.shell.quickJumpDialog.searchingEntity;
    }
    final visibleResultCount = _filteredModules.length + _entityEntries.length;
    final suffix = _canLoadMore ? '+' : '';
    if (_filteredModules.isNotEmpty && _entityEntries.isNotEmpty) {
      return context.t.shell.quickJumpDialog.footerSummaryWithRecords(
        visibleResultCount: '$visibleResultCount',
        suffix: suffix,
        value: '${_entityEntries.length}',
      );
    }
    return context.t.shell.quickJumpDialog.totalItem(
      visibleResultCount: '$visibleResultCount',
      suffix: suffix,
    );
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      Navigator.of(context).pop();
      return KeyEventResult.handled;
    }
    if (_queryController.value.isComposingRangeValid) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
      _moveSelection(1);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
      _moveSelection(-1);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter) {
      _confirmSelection();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Future<void> _loadMoreEntities() async {
    final searcher = widget.onSearchEntities;
    if (searcher == null ||
        _loadingMore ||
        !_canLoadMore ||
        _activeEntityQuery.isEmpty) {
      return;
    }
    final targetMenus = _hasMoreMenus.toList();
    if (targetMenus.isEmpty) return;

    final offsetByMenu = <RouterMenu, int>{};
    for (final menu in targetMenus) {
      offsetByMenu[menu] = _entityEntries
          .where((entry) => entry.menu == menu)
          .length;
    }
    final token = _searchToken;
    final previousVisibleCount =
        _filteredModules.length + _entityEntries.length;
    setState(() => _loadingMore = true);
    try {
      final page = await searcher(
        _activeEntityQuery,
        types: targetMenus,
        offsetByMenu: offsetByMenu,
      );
      if (!mounted || token != _searchToken) return;
      final existingKeys = {
        for (final entry in _entityEntries) (entry.menu, entry.id),
      };
      final appended = <QuickJumpEntityEntry>[
        for (final entry in page.entries)
          if (existingKeys.add((entry.menu, entry.id))) entry,
      ];
      final nextHasMore = {..._hasMoreMenus}
        ..removeAll(targetMenus)
        ..addAll(page.hasMoreMenus);
      setState(() {
        _entityEntries = [..._entityEntries, ...appended];
        _hasMoreMenus = nextHasMore;
        _loadingMore = false;
        if (appended.isNotEmpty && _selectedIndex >= previousVisibleCount) {
          _selectedIndex = previousVisibleCount;
        } else if (_totalItemCount == 0) {
          _selectedIndex = 0;
        } else if (_selectedIndex >= _totalItemCount) {
          _selectedIndex = _totalItemCount - 1;
        }
      });
    } catch (_) {
      if (!mounted || token != _searchToken) return;
      setState(() => _loadingMore = false);
    }
  }

  void _moveSelection(int delta) {
    if (_totalItemCount == 0) return;
    final nextIndex =
        (_selectedIndex + delta + _totalItemCount) % _totalItemCount;
    setState(() => _selectedIndex = nextIndex);
    _scrollToIndex(nextIndex);
  }

  void _onQueryChanged(String value) {
    final trimmed = value.trim();
    final lower = trimmed.toLowerCase();
    final matches = lower.isEmpty
        ? _allModules
        : _filterAndRank(_allModules, lower);

    _debounceTimer?.cancel();
    final token = ++_searchToken;
    final shouldSearchEntities =
        _entitySearchEnabled && GlobalEntitySearchUseCase.shouldSearch(trimmed);

    setState(() {
      _filteredModules = matches;
      _entityEntries = const [];
      _hasMoreMenus = const {};
      _activeEntityQuery = shouldSearchEntities ? trimmed : '';
      _searchingEntities = shouldSearchEntities;
      _loadingMore = false;
      _entitySearchFailed = false;
      _selectedIndex = 0;
    });

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }

    if (!shouldSearchEntities) return;

    if (widget.entitySearchDebounce == Duration.zero) {
      unawaited(_runEntitySearch(trimmed, token));
    } else {
      _debounceTimer = Timer(widget.entitySearchDebounce, () {
        unawaited(_runEntitySearch(trimmed, token));
      });
    }
  }

  Future<void> _runEntitySearch(String query, int token) async {
    final searcher = widget.onSearchEntities;
    if (searcher == null) return;
    try {
      final page = await searcher(query, offsetByMenu: const {});
      if (!mounted || token != _searchToken) return;
      setState(() {
        _entityEntries = page.entries;
        _hasMoreMenus = page.hasMoreMenus;
        _searchingEntities = false;
        _loadingMore = false;
        _entitySearchFailed = false;
        if (_totalItemCount == 0) {
          _selectedIndex = 0;
        } else if (_selectedIndex >= _totalItemCount) {
          _selectedIndex = _totalItemCount - 1;
        }
      });
    } catch (_) {
      if (!mounted || token != _searchToken) return;
      setState(() {
        _entityEntries = const [];
        _hasMoreMenus = const {};
        _searchingEntities = false;
        _loadingMore = false;
        _entitySearchFailed = true;
      });
    }
  }

  void _scrollToIndex(int index) {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final itemTop = _listVerticalPadding + index * _itemExtent;
    final itemBottom = itemTop + _itemExtent;
    final currentOffset = position.pixels;
    final viewportHeight = position.viewportDimension;
    double? targetOffset;
    if (itemTop - _listVerticalPadding < currentOffset) {
      targetOffset = itemTop - _listVerticalPadding;
    } else if (itemBottom + _listVerticalPadding >
        currentOffset + viewportHeight) {
      targetOffset = itemBottom + _listVerticalPadding - viewportHeight;
    }
    if (targetOffset != null) {
      _scrollController.jumpTo(
        targetOffset.clamp(position.minScrollExtent, position.maxScrollExtent),
      );
    }
  }

  void _selectEntityEntry(QuickJumpEntityEntry entry) {
    if (_submitted || !mounted) return;
    _submitted = true;
    Navigator.of(context).pop();
    widget.onSelectEntity?.call(entry);
  }

  void _selectModuleEntry(_QuickJumpModuleEntry entry) {
    if (_submitted || !mounted) return;
    _submitted = true;
    Navigator.of(context).pop();
    widget.onSelect(entry.menu, parentMenu: entry.parentMenu);
  }

  static List<_QuickJumpModuleEntry> _buildModuleEntries(
    List<FeatureEntity> features,
    FoxyTexts texts,
  ) {
    final fixedMenus = RouterMenu.sidebarMenus(const []).toSet();
    final featureByMenu = {
      for (final feature in features) feature.menu: feature,
    };
    return RouterMenu.values.map((menu) {
      final feature = featureByMenu[menu];
      final isFixed = fixedMenus.contains(menu);
      final isPinned = isFixed || (feature?.isPinned ?? false);
      final featureName = feature?.displayName(texts);
      final title = (featureName != null && featureName.isNotEmpty)
          ? featureName
          : texts.resolve(menu.title);
      final subtitle =
          feature?.displayDescription(texts) ?? texts.resolve(menu.description);
      return _QuickJumpModuleEntry(
        menu: menu,
        title: title,
        subtitle: subtitle,
        menuLabel: menu.listTitle(texts),
        category: isFixed ? '' : menu.category,
        parentMenu: isPinned ? null : RouterMenu.more,
      );
    }).toList();
  }

  static List<_QuickJumpModuleEntry> _filterAndRank(
    List<_QuickJumpModuleEntry> entries,
    String query,
  ) {
    final tokens = query.split(RegExp(r'\s+')).where((t) => t.isNotEmpty);
    final matched = entries
        .where((entry) => tokens.every(entry.searchText.contains))
        .toList();
    matched.sort((a, b) => a.rankFor(query).compareTo(b.rankFor(query)));
    return matched;
  }
}

final class _QuickJumpModuleEntry {
  final RouterMenu menu;
  final String title;
  final String subtitle;
  final String category;
  final RouterMenu? parentMenu;
  late final String _lowerTitle = title.toLowerCase();
  final String _lowerMenuLabel;
  late final String _lowerMenuName = menu.name.toLowerCase();
  late final String searchText = [
    _lowerTitle,
    _lowerMenuLabel,
    subtitle.toLowerCase(),
    _lowerMenuName,
    category.toLowerCase(),
  ].join(' ');

  _QuickJumpModuleEntry({
    required this.menu,
    required this.title,
    required this.subtitle,
    required this.category,
    required String menuLabel,
    required this.parentMenu,
  }) : _lowerMenuLabel = menuLabel.toLowerCase();

  int rankFor(String query) {
    if (_lowerTitle == query || _lowerMenuLabel == query) return 0;
    if (_lowerTitle.startsWith(query) || _lowerMenuLabel.startsWith(query)) {
      return 1;
    }
    if (_lowerTitle.contains(query) || _lowerMenuLabel.contains(query)) {
      return 2;
    }
    if (_lowerMenuName.startsWith(query)) return 3;
    return 4;
  }
}
