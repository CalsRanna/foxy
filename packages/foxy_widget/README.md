# foxy_widget

Foxy 的通用 Flutter UI 组件包，提供与业务实体和路由解耦的布局、表格、分页、表单、上下文菜单与游戏图标显示组件。

## 公开入口

统一通过 `package:foxy_widget/foxy_widget.dart` 导入，禁止跨包导入 `lib/src/`：

- 布局与导航：`FoxyHeader`、`FoxyKbd`、`FoxyLazyIndexedStack`、`FoxyListPageLayout`、`FoxyLoadingIndicator`、`FoxyTab`
- 表单：`FoxyFormItem`、`FoxyFormSection`
- 表格与菜单：`FoxyDataTable`、`FoxyPagination`、`FoxyTableSection`、`FoxyContextMenu`
- 视觉设计 Token：`FoxyFontSize`、`FoxyIconSize`、`FoxyRadius`、`FoxySpacing`
- 游戏图标：`FoxyBlpIconProvider`、`FoxyGameAssetIcon`、`FoxyIconText`（底层 `FoxyBlpDecoder` 为内部实现，不对外导出）

本包不依赖主应用 `foxy` 的实体、仓储、路由或全局状态；所有文件名以 `foxy_` 开头、类名以 `Foxy` 开头。

## 验证

```sh
dart analyze
flutter test
```
