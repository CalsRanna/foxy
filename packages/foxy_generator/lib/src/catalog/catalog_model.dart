final class CatalogDetailPage {
  final String path;
  final String className;
  final String? keyParamName;
  final List<CatalogTab> tabs;

  const CatalogDetailPage({
    required this.path,
    required this.className,
    required this.keyParamName,
    required this.tabs,
  });
}

final class CatalogEntity {
  final String className;
  final String table;
  final String libRelativePath;
  final List<CatalogKeyField> keyFields;
  final Map<String, String> columnsByField;
  final Set<String> signedColumns;

  const CatalogEntity({
    required this.className,
    required this.table,
    required this.libRelativePath,
    required this.keyFields,
    required this.columnsByField,
    required this.signedColumns,
  });
}

final class CatalogKeyField {
  final String fieldName;
  final String column;

  const CatalogKeyField({required this.fieldName, required this.column});
}

final class CatalogListPage {
  final String className;
  final String menuName;
  final String detailPageName;
  final CatalogEntity primaryEntity;
  final List<String> filters;

  const CatalogListPage({
    required this.className,
    required this.menuName,
    required this.detailPageName,
    required this.primaryEntity,
    required this.filters,
  });
}

/// Syntax-only metadata shared by the feature catalog and route registry.
final class CatalogSources {
  final Map<String, CatalogEntity> entities;
  final List<CatalogListPage> listPages;
  final Map<String, CatalogDetailPage> detailPages;
  final Map<String, CatalogView> views;

  const CatalogSources({
    required this.entities,
    required this.listPages,
    required this.detailPages,
    required this.views,
  });
}

final class CatalogTab {
  final String label;
  final String widgetName;

  const CatalogTab({required this.label, required this.widgetName});
}

final class CatalogView {
  final List<CatalogViewModel> viewModels;
  final bool usesTableSection;

  const CatalogView({required this.viewModels, required this.usesTableSection});

  CatalogViewModel? get primaryViewModel =>
      viewModels.where((vm) => vm.entity != null).firstOrNull;
}

final class CatalogViewModel {
  final CatalogEntity? entity;
  final bool isTable;

  const CatalogViewModel({required this.entity, required this.isTable});
}
