import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/platform/system_font.dart';
import 'package:foxy/shared/platform/system_font_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel(SystemFontService.channelName);

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  group('SystemFont', () {
    test('matches both localized display name and family name', () {
      const font = SystemFont(family: 'PingFang SC', displayName: '苹方-简');
      expect(font.matchesQuery(''), isTrue);
      expect(font.matchesQuery('苹方'), isTrue);
      expect(font.matchesQuery('pingfang'), isTrue);
      expect(font.matchesQuery('Arial'), isFalse);
    });
  });

  group('SystemFontService', () {
    test(
      'normalizes, deduplicates, sorts, and caches platform fonts',
      () async {
        var calls = 0;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (call) async {
              expect(call.method, SystemFontService.listMethod);
              calls++;
              return [
                {'family': 'PingFang SC', 'displayName': '苹方-简'},
                {'family': 'Arial', 'displayName': 'Arial'},
                {'family': 'Arial', 'displayName': 'Duplicate Arial'},
                {'family': '   ', 'displayName': 'Empty'},
                'Helvetica Neue',
              ];
            });

        final service = SystemFontService(channel: channel);
        final first = await service.listFonts();
        final second = await service.listFonts();

        expect(calls, 1);
        expect(identical(first, second), isTrue);
        expect(first, const [
          SystemFont(family: 'Arial', displayName: 'Arial'),
          SystemFont(family: 'Helvetica Neue', displayName: 'Helvetica Neue'),
          SystemFont(family: 'PingFang SC', displayName: '苹方-简'),
        ]);

        await service.listFonts(forceRefresh: true);
        expect(calls, 2);
      },
    );

    test(
      'returns empty list when platform channel is not implemented',
      () async {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null);

        final service = SystemFontService(channel: channel);
        expect(await service.listFonts(), isEmpty);
      },
    );
  });
}
