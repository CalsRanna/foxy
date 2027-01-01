# foxy_ui

Foxy 的通用 Flutter UI 组件包，提供与业务实体和路由解耦的布局、表格、分页、表单、上下文菜单与游戏图标显示组件。

## 公开入口

UI 层统一通过 `package:foxy_ui/foxy_ui.dart` 导入，非 UI 配置/状态层可通过纯 Dart 入口 `package:foxy_ui/foxy_theme_model.dart` 导入主题配置枚举，禁止跨包导入 `lib/src/`：

- 主题与视觉设计系统。`FoxyTheme` 提供静态视觉常量（`button*`、`fontSize*`、`iconSize*`、`radius*`、`spacing*`、`transparent`），`FoxyThemeData`、`FoxyColorScheme`、`FoxyThemeMode`、`FoxyThemePreset` 描述主题和配色，`FoxyThemeTransition` 负责主题过渡。
- 按钮与标签：`FoxyBadge`、`FoxyButton`、`FoxyButtonSize`、`FoxyIconButton`、`FoxySegmentedControl`
- 布局与导航：`FoxyDetailPageLayout`（含 `FoxyDetailHeaderActionsScope`）、`FoxyHeader`、`FoxyKbd`、`FoxyLazyIndexedStack`、`FoxyLoadingIndicator`、`FoxyPageHeader`、`FoxyTab`
- 表单：`FoxyFormItem`、`FoxyFormRow`、`FoxyFormSection`
- 表格与菜单：`FoxyDataTable`、`FoxyPagination`、`FoxyTableLayoutUtil`、`FoxyTableSection`、`FoxyListToolbar`（含 `FoxyListToolbarScope`）、`FoxyContextMenu`
- 游戏图标：`FoxyBlpIconProvider`、`FoxyGameAssetIcon`、`FoxyIconText`（底层 `FoxyBlpDecoder` 为内部实现，不对外导出）

本包不依赖主应用 `foxy` 的实体、仓储、路由或全局状态。文件名以 `foxy_` 开头，公开类以 `Foxy` 开头，私有类以 `_Foxy` 开头。

## 验证

```sh
dart analyze
flutter test
```
