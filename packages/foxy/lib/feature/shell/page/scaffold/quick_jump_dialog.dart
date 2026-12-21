import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Command-palette dialog for jumping directly to any desktop module.
class QuickJumpDialog extends StatefulWidget {
  final List<FeatureEntity> features;
  final RouterMenu activeMenu;
  final void Function(RouterMenu menu, {RouterMenu? parentMenu}) onSelect;

  const QuickJumpDialog({
    super.key,
    required this.features,
    required this.activeMenu,
    required this.onSelect,
  });

  @override
  State<QuickJumpDialog> createState() => _QuickJumpDialogState();
}

class _QuickJumpDialogState extends State<QuickJumpDialog> {
  static const _itemExtent = 56.0;
  static const _listVerticalPadding = FoxyTheme.spacingSm;

  final _queryController = TextEditingController();
  final _scrollController = ScrollController();
  late final _inputFocusNode = FocusNode(onKeyEvent: _handleKeyEvent);
  late final List<_QuickJumpEntry> _allEntries = _buildEntries(widget.features);
  late List<_QuickJumpEntry> _filteredEntries = _allEntries;
  Offset? _lastHoverPosition;
  var _selectedIndex = 0;
  var _submitted = false;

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
                  child: _filteredEntries.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: FoxyTheme.spacing2xl,
                          ),
                          child: Center(
                            child: Text(
                              '没有匹配的模块',
                              style: TextStyle(
                                fontSize: FoxyTheme.fontSizeBody,
                                color: colors.mutedForeground,
                              ),
                            ),
                          ),
                        )
                      : ListView.builder(
                          controller: _scrollController,
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(
                            vertical: _listVerticalPadding,
                          ),
                          itemExtent: _itemExtent,
                          itemCount: _filteredEntries.length,
                          itemBuilder: (context, index) => _buildItem(
                            context,
                            _filteredEntries[index],
                            index,
                          ),
                        ),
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
  void dispose() {
    _inputFocusNode.dispose();
    _queryController.dispose();
    _scrollController.dispose();
    super.dispose();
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
              Text('选择', style: hintStyle),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingXs,
            children: [
              const FoxyKbd('↵'),
              Text('跳转', style: hintStyle),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingXs,
            children: [
              const FoxyKbd('Esc'),
              Text('关闭', style: hintStyle),
            ],
          ),
          const Spacer(),
          Text('共 ${_filteredEntries.length} 项', style: hintStyle),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, _QuickJumpEntry entry, int index) {
    final colors = FoxyTheme.colorsOf(context);
    final selected = index == _selectedIndex;
    final isCurrent = entry.menu == widget.activeMenu;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingSm,
        vertical: FoxyTheme.spacingXs,
      ),
      child: Semantics(
        button: true,
        selected: selected,
        label: entry.title,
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
            onTap: () => _selectEntry(entry),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: FoxyTheme.spacingMd,
              ),
              decoration: BoxDecoration(
                color: selected ? colors.accent : FoxyTheme.transparent,
                borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
              ),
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
                      '当前',
                      style: TextStyle(
                        fontSize: FoxyTheme.fontSizeSmall,
                        fontWeight: FoxyTheme.fontWeightMedium,
                        color: colors.primary,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchHeader(FoxyColorScheme colors) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FoxyTheme.spacingMd,
        vertical: FoxyTheme.spacingSm,
      ),
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Icon(
            LucideIcons.search,
            size: FoxyTheme.iconSizeMd,
            color: colors.mutedForeground,
          ),
          Expanded(
            child: ShadInput(
              controller: _queryController,
              focusNode: _inputFocusNode,
              autofocus: true,
              placeholder: const Text('搜索模块名称或英文标识'),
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
        ],
      ),
    );
  }

  void _confirmSelection() {
    if (_filteredEntries.isEmpty) return;
    _selectEntry(_filteredEntries[_selectedIndex]);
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

  void _moveSelection(int delta) {
    if (_filteredEntries.isEmpty) return;
    final nextIndex =
        (_selectedIndex + delta + _filteredEntries.length) %
        _filteredEntries.length;
    setState(() => _selectedIndex = nextIndex);
    _scrollToIndex(nextIndex);
  }

  void _onQueryChanged(String value) {
    final trimmed = value.trim().toLowerCase();
    final matches = trimmed.isEmpty
        ? _allEntries
        : _filterAndRank(_allEntries, trimmed);
    setState(() {
      _filteredEntries = matches;
      _selectedIndex = 0;
    });
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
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

  void _selectEntry(_QuickJumpEntry entry) {
    if (_submitted || !mounted) return;
    _submitted = true;
    Navigator.of(context).pop();
    widget.onSelect(entry.menu, parentMenu: entry.parentMenu);
  }

  static List<_QuickJumpEntry> _buildEntries(List<FeatureEntity> features) {
    final fixedMenus = RouterMenu.sidebarMenus(const []).toSet();
    final featureByMenu = {
      for (final feature in features) feature.routerMenu: feature,
    };
    return RouterMenu.values.map((menu) {
      final feature = featureByMenu[menu.name];
      final isFixed = fixedMenus.contains(menu);
      final isPinned = isFixed || (feature?.isPinned ?? false);
      final featureName = feature?.name;
      final title = (featureName != null && featureName.isNotEmpty)
          ? featureName
          : menu.title;
      final subtitle = feature?.description ?? '';
      return _QuickJumpEntry(
        menu: menu,
        title: title,
        subtitle: subtitle,
        category: feature?.category ?? '',
        parentMenu: isPinned ? null : RouterMenu.more,
      );
    }).toList();
  }

  static List<_QuickJumpEntry> _filterAndRank(
    List<_QuickJumpEntry> entries,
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

final class _QuickJumpEntry {
  final RouterMenu menu;
  final String title;
  final String subtitle;
  final String category;
  final RouterMenu? parentMenu;
  late final String _lowerTitle = title.toLowerCase();
  late final String _lowerMenuLabel = menu.label.toLowerCase();
  late final String _lowerMenuName = menu.name.toLowerCase();
  late final String searchText = [
    _lowerTitle,
    _lowerMenuLabel,
    subtitle.toLowerCase(),
    _lowerMenuName,
    category.toLowerCase(),
  ].join(' ');

  _QuickJumpEntry({
    required this.menu,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.parentMenu,
  });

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
