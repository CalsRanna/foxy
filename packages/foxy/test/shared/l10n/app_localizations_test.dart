import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final zhArb = _ArbCatalog.read('app_zh.arb');
  final enArb = _ArbCatalog.read('app_en.arb');

  test('the Chinese and English catalogs share the same keys', () {
    expect(enArb.keys, zhArb.keys);
  });

  test('every key carries the same placeholder metadata', () {
    for (final key in zhArb.keys) {
      expect(
        enArb.metadata[key]?.placeholderTypes ?? const {},
        zhArb.metadata[key]?.placeholderTypes ?? const {},
        reason: '$key has mismatched placeholder types',
      );
    }
  });

  test('the generated localizations expose every catalog key', () {
    final generated = File('lib/shared/l10n/generated/app_localizations.g.dart')
        .readAsStringSync();
    for (final key in zhArb.keys) {
      expect(
        generated.contains('get $key;') || generated.contains(' $key('),
        isTrue,
        reason: '$key is missing from the generated localizations',
      );
    }
  });
}

class _ArbCatalog {
  final Set<String> keys;
  final Map<String, _ArbMetadata> metadata;

  const _ArbCatalog({required this.keys, required this.metadata});

  factory _ArbCatalog.read(String fileName) {
    final file = File('lib/shared/l10n/$fileName');
    if (!file.existsSync()) {
      throw StateError('$fileName is missing');
    }
    final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final keys = <String>{};
    final metadata = <String, _ArbMetadata>{};
    for (final entry in json.entries) {
      if (entry.key.startsWith('@@')) continue;
      if (entry.key.startsWith('@')) {
        metadata[entry.key.substring(1)] = _ArbMetadata(
          (entry.value as Map<String, dynamic>)['placeholders'],
        );
        continue;
      }
      keys.add(entry.key);
    }
    return _ArbCatalog(keys: keys, metadata: metadata);
  }
}

class _ArbMetadata {
  final Map<String, String> placeholderTypes;

  _ArbMetadata(Object? placeholders)
    : placeholderTypes = placeholders is Map<String, dynamic>
          ? placeholders.map(
              (name, definition) => MapEntry(
                name,
                (definition as Map<String, dynamic>)['type'] as String? ??
                    'String',
              ),
            )
          : const {};
}
