import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_photo/services/app_settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:minimo_photo/services/external_photo_import_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('minimo_photo/external_photos');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  test(
    'sharing restores preferences and Shortcuts override only quality once',
    () async {
      SharedPreferences.setMockInitialValues({
        'compression_quality': 'high',
        'keep_exif': false,
      });
      await AppSettingsService.instance.load();
      final service = ExternalPhotoImportService();
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      for (final (preset, quality) in [
        (null, 90),
        ('medium', 82),
        ('low', 72),
        (null, 90),
      ]) {
        messenger.setMockMethodCallHandler(
          channel,
          (_) async => {
            'preset': ?preset,
            'files': [
              {'path': '/tmp/shared.jpg', 'name': 'shared.jpg', 'size': 123},
            ],
          },
        );
        final settings = (await service.consume())!.settings;
        expect(settings.quality, quality);
        expect(settings.keepExif, isFalse);
      }
    },
  );

  test(
    'imports shared photos with Shortcut quality and handles empty inbox',
    () async {
      var pending = true;
      messenger.setMockMethodCallHandler(channel, (call) async {
        expect(call.method, 'consumeExternalPhotos');
        if (!pending) return null;
        pending = false;
        return {
          'preset': 'low',
          'files': [
            {'path': '/tmp/shared.jpg', 'name': 'shared.jpg', 'size': 123},
          ],
        };
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      final service = ExternalPhotoImportService();
      final import = await service.consume();
      expect(import?.photos.single.name, 'shared.jpg');
      expect(import?.settings.quality, 72);
      expect(import?.settings.maxDimension, 1600);
      expect(await service.consume(), isNull);
    },
  );
}
