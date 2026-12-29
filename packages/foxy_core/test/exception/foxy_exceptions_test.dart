import 'dart:async';

import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/asset.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:laconic/laconic.dart';
import 'package:test/test.dart';

void main() {
  group('List refresh failures', () {
    for (final (itemsFail, countFails) in [
      (true, false),
      (false, true),
      (true, true),
    ]) {
      test(
        'localizes items=$itemsFail and count=$countFails at display time',
        () async {
          final records = itemsFail
              ? Future<List<int>>.error(const FormatException())
              : Future.value(<int>[]);
          final count = countFails
              ? Future<int>.error(
                  LaconicException(
                    'missing table',
                    driver: 'mysql',
                    code: '1146',
                  ),
                )
              : Future.value(0);
          try {
            await (records, count).wait;
            fail('Expected a failed list query');
          } on ParallelWaitError<Object?, Object?> catch (error) {
            final message = FoxyTexts.msg.errors.refreshFailed(
              FoxyExceptions.describe(error),
            );
            for (final texts in [FoxyTexts.chinese, FoxyTexts.english]) {
              final reason = itemsFail
                  ? FoxyTexts.msg.errors.format
                  : FoxyTexts.msg.errors.tableMissing;
              expect(
                texts.resolve(message),
                texts.errors.refreshFailed(reason),
              );
            }
          }
        },
      );
    }
  });

  group('FoxyExceptions.describe', () {
    test('nested reasons resolve against the active catalog', () {
      final error = FoxyTexts.msg.errors.saveFailed(
        FoxyExceptions.describe(const DuplicateKeyException('test')),
      );
      expect(
        FoxyTexts.english.resolve(error),
        'Could not save. A record with this primary key already exists.',
      );
      expect(
        FoxyTexts.chinese.resolve(
          FoxyExceptions.describe(const DungeonAccessConflictException(42)),
        ),
        contains('#42'),
      );
    });
  });

  group('FoxyExceptions.message', () {
    test('maps AgentHttpException by status code', () {
      expect(
        FoxyExceptions.message(
          AgentHttpException(statusCode: 401, body: 'unauthorized'),
        ),
        'AI 模型鉴权失败，请检查 API Key 和权限配置',
      );
      expect(
        FoxyExceptions.message(
          AgentHttpException(statusCode: 404, body: 'not found'),
        ),
        'AI 模型接口或模型名称不存在，请检查服务商配置',
      );
      expect(
        FoxyExceptions.message(
          AgentHttpException(statusCode: 429, body: 'rate limit'),
        ),
        'AI 模型请求过于频繁或额度不足，请稍后重试',
      );
      expect(
        FoxyExceptions.message(
          AgentHttpException(statusCode: 503, body: 'unavailable'),
        ),
        'AI 模型服务暂时不可用（HTTP 503），请稍后重试',
      );
      expect(
        FoxyExceptions.message(
          AgentHttpException(statusCode: 400, body: 'bad request'),
        ),
        'AI 模型请求失败（HTTP 400），请检查配置后重试',
      );
    });

    test('maps AgentException and DbcFileException to Chinese copy', () {
      expect(
        FoxyExceptions.message(const AgentException('stream ended')),
        'AI 助手调用失败，请检查网络和模型配置后重试',
      );
      expect(
        FoxyExceptions.message(const DbcFileException('invalid header')),
        'DBC 文件格式或内容无效，请检查文件后重试',
      );
    });

    test('AgentHttpException.toString preserves its subclass name', () {
      final error = AgentHttpException(statusCode: 500, body: 'boom');
      expect(error.toString(), startsWith('AgentHttpException: '));
    });

    test('maps common MySQL LaconicException codes to Chinese copy', () {
      LaconicException mysqlError(String code) =>
          LaconicException('mysql $code', driver: 'mysql', code: code);

      expect(FoxyExceptions.message(mysqlError('1062')), '相同主键的记录已存在');
      expect(FoxyExceptions.message(mysqlError('1205')), '数据库等待锁超时，请稍后重试');
      expect(FoxyExceptions.message(mysqlError('1213')), '数据库发生并发锁冲突，请重试');
      expect(FoxyExceptions.message(mysqlError('1451')), '该记录正被其他数据引用，无法删除或修改');
      expect(
        FoxyExceptions.message(mysqlError('1054')),
        '数据库表缺少所需字段，请确认服务端为受支持的 AzerothCore 版本',
      );
      expect(
        FoxyExceptions.message(mysqlError('1146')),
        '数据库缺少所需数据表，请确认所选数据库正确或先导入对应 DBC',
      );
      expect(MysqlErrorUtil.isRetryableLockError(mysqlError('1213')), isTrue);
      expect(MysqlErrorUtil.isRetryableLockError(mysqlError('1205')), isTrue);
      expect(
        MysqlErrorUtil.isRetryableLockError(
          LaconicException('pg 1213', driver: 'postgres', code: '1213'),
        ),
        isFalse,
      );
    });
  });
}
