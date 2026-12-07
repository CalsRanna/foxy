/// Action kind recorded in `foxy.activity_log` and written-entity events.
enum ActivityActionType {
  create('新建'),
  update('更新'),
  delete('删除'),
  copy('复制');

  final String label;

  const ActivityActionType(this.label);

  static ActivityActionType fromString(String value) {
    return ActivityActionType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ActivityActionType.update,
    );
  }
}
