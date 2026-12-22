import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minimo_photo/features/compression/bloc/compress_bloc.dart';
import 'package:minimo_photo/features/compression/bloc/compress_state.dart';
import 'package:minimo_photo/features/compression/data/photo_compressor_adapter.dart';
import 'package:minimo_photo/features/compression/domain/compression_settings.dart';
import 'package:minimo_photo/features/compression/domain/picked_photo.dart';
import 'package:minimo_photo/features/compression/presentation/widgets/compression_bottom_actions.dart';
import 'package:minimo_photo/features/compression/presentation/widgets/compression_mode_switch.dart';
import 'package:minimo_photo/features/compression/presentation/widgets/compression_settings_view.dart';
import 'package:minimo_photo/generated/l10n.dart';

void main() {
  testWidgets('mode switch exposes selected state', (tester) async {
    var mode = CompressionOptionsMode.simple;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: S.supportedLocales,
        home: StatefulBuilder(
          builder: (context, setState) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true),
            child: CompressionModeSwitch(
              value: mode,
              onChanged: (value) => setState(() => mode = value),
            ),
          ),
        ),
      ),
    );

    expect(_selectedModes(tester), [true, false]);
    await tester.tap(find.text('advanced'));
    await tester.pump();
    expect(_selectedModes(tester), [false, true]);
  });

  testWidgets('compact settings switch modes without overflow', (tester) async {
    final bloc = CompressBloc(
      initialPhotos: const [
        PickedPhoto(path: 'photo.jpg', name: 'photo.jpg', size: 1000),
      ],
      photoCompressorAdapter: _FakePhotoCompressorAdapter(),
    );
    addTearDown(bloc.close);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: S.supportedLocales,
        home: BlocProvider.value(
          value: bloc,
          child: Scaffold(
            body: SizedBox(
              height: 600,
              child: BlocBuilder<CompressBloc, CompressState>(
                builder: (context, state) =>
                    CompressionSettingsView(state: state, onAddPhotos: () {}),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    await tester.tap(find.text('advanced'));
    await tester.pumpAndSettle();
    expect(find.text('maximum dimension'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('target validates per photo and clears on advanced mode', (
    tester,
  ) async {
    const mb = 1_000_000;
    final bloc = CompressBloc(
      initialPhotos: const [
        PickedPhoto(path: 'a.jpg', name: 'a.jpg', size: mb * 2),
        PickedPhoto(path: 'b.jpg', name: 'b.jpg', size: mb ~/ 4),
      ],
      photoCompressorAdapter: _FakePhotoCompressorAdapter(),
    );
    addTearDown(bloc.close);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: S.supportedLocales,
        home: BlocProvider.value(
          value: bloc,
          child: Scaffold(
            body: BlocBuilder<CompressBloc, CompressState>(
              builder: (_, state) =>
                  CompressionSettingsView(state: state, onAddPhotos: () {}),
            ),
          ),
        ),
      ),
    );
    final field = find.byType(TextField);
    await tester.ensureVisible(field);
    Future<void> enter(String value) async {
      await tester.enterText(field, value);
      await tester.pumpAndSettle();
    }

    bool enabled() =>
        tester
            .widget<CompressionBottomActions>(
              find.byType(CompressionBottomActions),
            )
            .onCompress !=
        null;
    await enter('0');
    expect(enabled(), isFalse);
    await enter('2');
    expect(enabled(), isFalse);
    await enter('20');
    expect(bloc.state.settings.targetBytes, 20_000_000);
    await enter('1.01');
    expect(bloc.state.settings.targetBytes, 1_010_000);
    await enter('0,5');
    expect(bloc.state.settings.targetBytes, 500_000);
    expect(bloc.state.displayEstimatedSize, 750_000);
    expect(bloc.state.targetTotal, mb * 3 ~/ 4);
    expect(enabled(), isTrue);
    expect(find.textContaining('1 of 2'), findsOneWidget);
    await tester.ensureVisible(find.text('advanced'));
    await tester.tap(find.text('advanced'));
    await tester.pumpAndSettle();
    expect(bloc.state.settings.targetBytes, isNull);
  });

  testWidgets('advanced sliders accept values between old presets', (
    tester,
  ) async {
    final bloc = CompressBloc(
      initialPhotos: const [
        PickedPhoto(path: 'photo.jpg', name: 'photo.jpg', size: 1000),
      ],
      photoCompressorAdapter: _FakePhotoCompressorAdapter(),
    );
    addTearDown(bloc.close);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: S.supportedLocales,
        home: BlocProvider.value(
          value: bloc,
          child: Scaffold(
            body: BlocBuilder<CompressBloc, CompressState>(
              builder: (context, state) =>
                  CompressionSettingsView(state: state, onAddPhotos: () {}),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('advanced'));
    await tester.pumpAndSettle();

    final sliders = find.byType(Slider);
    expect(sliders, findsNWidgets(2));
    tester.widget<Slider>(sliders.first).onChangeEnd!(83);
    await tester.pump();
    expect(bloc.state.settings.quality, 83);

    tester.widget<Slider>(sliders.last).onChangeEnd!(2333);
    await tester.pump();
    expect(bloc.state.settings.maxDimension, 2333);
    expect(
      tester.widget<Slider>(sliders.last).semanticFormatterCallback!(2333),
      '2333 px',
    );
    await tester.ensureVisible(find.text('original'));
    await tester.tap(find.text('original'));
    await tester.pump();
    expect(bloc.state.settings.maxDimension, isNull);
    expect(
      tester.widget<Slider>(sliders.last).semanticFormatterCallback!(3840),
      'original',
    );
    await tester.pump(const Duration(milliseconds: 150));
  });
}

List<bool> _selectedModes(WidgetTester tester) => tester
    .widgetList<Semantics>(find.byType(Semantics))
    .where((widget) => widget.properties.button == true)
    .map((widget) => widget.properties.selected ?? false)
    .toList();

class _FakePhotoCompressorAdapter extends PhotoCompressorAdapter {
  @override
  Future<String?> createThumbnail(String inputPath) async => null;

  @override
  Future<int?> estimateCompressedSize(
    Iterable<PickedPhoto> photos,
    CompressionSettings settings, {
    bool Function()? isCancelled,
  }) async => 500;
}
