import 'package:foxy_core/src/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202612210000 implements Migration {
  @override
  String get name => 'migration_202612210000';

  @override
  Future<void> migrate(Laconic laconic) async {
    await laconic.statement('''
      create table if not exists foxy.integrity_scans (
        scan_id varchar(36) primary key,
        world_database varchar(64) collate utf8mb4_bin not null,
        scanned_table_count int not null default 0,
        scanned_rule_count int not null default 0,
        rule_results_json text not null,
        skipped_dbc_json text not null,
        created_at timestamp default current_timestamp,
        index idx_integrity_scans_world_created (world_database, created_at)
      ) default charset=utf8mb4 collate=utf8mb4_unicode_ci
    ''');
    await laconic.statement('''
      create table if not exists foxy.integrity_issues (
        id bigint auto_increment primary key,
        scan_id varchar(36) not null,
        world_database varchar(64) collate utf8mb4_bin not null,
        rule_id varchar(64) not null,
        rule_label varchar(64) not null,
        severity varchar(16) not null,
        table_name varchar(128) not null,
        table_label varchar(128) not null,
        record_key varchar(255) not null,
        reason text not null,
        key_values_json text not null,
        created_at timestamp default current_timestamp,
        index idx_integrity_issues_scan_severity (scan_id, severity, id),
        index idx_integrity_issues_world_scan (world_database, scan_id)
      ) default charset=utf8mb4 collate=utf8mb4_unicode_ci
    ''');
  }
}
