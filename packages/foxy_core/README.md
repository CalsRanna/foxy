# foxy_core

Foxy 的纯 Dart 运行时底座包，不依赖 Flutter、桌面插件或业务表实体。

统一入口：`package:foxy_core/foxy_core.dart`（禁止跨包导入 `src/`）。

包含能力：
- 数据库连接、事务协调、Schema 迁移、错误识别、通用仓储 Mixin 与活动行写入
- 业务异常密封类（`FoxyException`）与用户文案映射
- 事件总线（`EventBus`）与实体写入事件（`EntityWrittenEvent`）
- 配置文件读写、服务端目录解析与封面选择
- 纯 Dart 表单解析/格式化、DBC 多语言编解码与数据库多语言变更协议
- 技术日志输出（`LoggerUtil`）与通用工作流状态定义

界面文案不在本包：词条目录、类型化访问器与生成器位于 `foxy_i18n`，本包 `lib/` 仅依赖轻量入口 `package:foxy_i18n/message.dart` 传递 `FoxyMessage`（不拉入预编译中英文译文表）。
