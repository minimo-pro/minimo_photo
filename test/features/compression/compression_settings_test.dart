import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_photo/features/compression/bloc/compress_bloc.dart';
import 'package:minimo_photo/features/compression/bloc/compress_event.dart';
import 'package:minimo_photo/services/app_settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:minimo_photo/features/compression/data/photo_compressor_adapter.dart';
import 'package:minimo_photo/features/compression/domain/compression_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('restores preset and EXIF independently of manual edits and location removal', () async {
    SharedPreferences.setMockInitialValues({'remove_location': true});
    final app = AppSettingsService.instance;
    await app.load();
    final bloc = CompressBloc();
    addTearDown(bloc.close);
    expect(bloc.state.settings.quality, 82);
    expect(bloc.state.settings.maxDimension, 2560);
    expect(bloc.state.settings.keepExif, isTrue);
    expect(app.saveBesideOriginal, isFalse);

    bloc.add(
      CompressSettingsChanged(bloc.state.settings.copyWith(keepExif: false)),
    );
    await bloc.stream.firstWhere((s) => !s.settings.keepExif);
    for (final preset in [
      SimpleCompressionQuality.high,
      SimpleCompressionQuality.low,
      SimpleCompressionQuality.medium,
    ]) {
      final expected = CompressionSettings.forSimpleQuality(preset);
      bloc.add(CompressSimpleQualityChanged(preset));
      await bloc.stream.firstWhere(
        (s) => s.settings.quality == expected.quality,
      );
      expect(bloc.state.settings.keepExif, isFalse);
      bloc.add(
        CompressSettingsChanged(
          bloc.state.settings.copyWith(quality: 67, maxDimension: 1800),
        ),
      );
      await bloc.stream.firstWhere((s) => s.settings.quality == 67);
      await app.load();
      final next = CompressBloc();
      expect(next.state.settings.quality, expected.quality);
      expect(next.state.settings.maxDimension, expected.maxDimension);
      expect(next.state.settings.keepExif, isFalse);
      expect(app.removeLocation, isTrue);
      await next.close();
    }
    bloc.add(
      CompressSettingsChanged(bloc.state.settings.copyWith(keepExif: true)),
    );
    await bloc.stream.firstWhere((s) => s.settings.keepExif);
    await app.load();
    expect(app.compressionSettings().keepExif, isTrue);
  });

  test('invalid preset falls back to medium', () async {
    SharedPreferences.setMockInitialValues({'compression_quality': 'unknown'});
    await AppSettingsService.instance.load();
    expect(
      AppSettingsService.instance.compressionSettings().simpleQuality,
      SimpleCompressionQuality.medium,
    );
  });

  test('presets trade quality for dimensions', () {
    final high = CompressionSettings.forSimpleQuality(
      SimpleCompressionQuality.high,
    );
    final medium = CompressionSettings.forSimpleQuality(
      SimpleCompressionQuality.medium,
    );
    final low = CompressionSettings.forSimpleQuality(
      SimpleCompressionQuality.low,
    );

    expect(high.maxDimension, isNull);
    expect(medium.maxDimension, 2560);
    expect(low.maxDimension, 1600);
    expect(high.quality, greaterThan(low.quality));
  });

  test('compression output must save at least ten percent', () {
    expect(PhotoCompressorAdapter.isUsefulCompression(1000, 900), isTrue);
    expect(PhotoCompressorAdapter.isUsefulCompression(1000, 901), isFalse);
  });
}
