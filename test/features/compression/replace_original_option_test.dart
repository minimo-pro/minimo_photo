import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_photo/features/compression/bloc/compress_bloc.dart';
import 'package:minimo_photo/features/compression/bloc/compress_state.dart';
import 'package:minimo_photo/features/compression/domain/compression_result.dart';
import 'package:minimo_photo/features/compression/domain/picked_photo.dart';
import 'package:minimo_photo/features/compression/presentation/widgets/compression_result_view.dart';
import 'package:minimo_photo/generated/l10n.dart';
import 'package:minimo_photo/services/app_settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:minimo_photo/widgets/animated_asset_checkbox.dart';

void main() {
  testWidgets('only safe gallery choices persist across sessions', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final settings = AppSettingsService.instance;
    const gallery = PickedPhoto(
      path: '/missing-original.jpg',
      name: 'original.jpg',
      size: 100,
      sourceIdentifier: 'asset-1',
      canPreserveMetadata: true,
    );
    const limited = PickedPhoto(
      path: '/missing-original.jpg',
      name: 'original.jpg',
      size: 100,
      sourceIdentifier: 'asset-2',
    );
    Finder mode(String name) => find.byKey(ValueKey('gallery-save-mode-$name'));
    bool selected(String name) => tester
        .widget<AnimatedAssetCheckbox>(
          find.descendant(
            of: mode(name),
            matching: find.byType(AnimatedAssetCheckbox),
          ),
        )
        .value;

    for (final (photo, expected, choice) in [
      (gallery, 'copy', 'besideOriginal'),
      (limited, 'copy', 'copy'),
      (gallery, 'besideOriginal', 'replaceOriginal'),
      (gallery, 'besideOriginal', 'copy'),
      // Photos can request permission during replacement.
      (limited, 'copy', 'replaceOriginal'),
      (gallery, 'copy', 'copy'),
    ]) {
      await settings.load();
      final bloc = CompressBloc();
      addTearDown(bloc.close);
      final state = bloc.state.copyWith(
        status: CompressStatus.done,
        photos: [photo],
        thumbnailPaths: [null],
        photoStatuses: [PhotoCompressionStatus.compressed],
        results: [
          CompressedPhoto(
            source: photo,
            result: CompressionResult(
              success: true,
              outputPath: '/tmp/compressed.jpg',
              originalSize: 100,
              outputSize: 50,
            ),
          ),
        ],
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: TargetPlatform.iOS),
          localizationsDelegates: const [
            S.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: S.supportedLocales,
          home: BlocProvider.value(
            value: bloc,
            child: Scaffold(
              body: CompressionResultView(state: state, onTryAgain: () {}),
            ),
          ),
        ),
      );
      await tester.tap(find.text('save'));
      await tester.pumpAndSettle();
      expect(selected(expected), isTrue);
      expect(selected('replaceOriginal'), isFalse);
      await tester.ensureVisible(mode(choice));
      await tester.pumpAndSettle();
      await tester.tap(mode(choice));
      await tester.pumpAndSettle();
      expect(selected(choice), isTrue);
      Navigator.of(tester.element(mode(choice))).pop();
      await tester.pumpAndSettle();
      await tester.pumpWidget(const SizedBox());
    }
  });
}
