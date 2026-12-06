import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:minimo_photo/generated/l10n.dart';
import 'package:minimo_photo/screens/info_screen.dart';
import 'package:minimo_photo/theme/app_theme.dart';

void main() {
  testWidgets('email works when package details fail', (tester) async {
    const packageChannel = MethodChannel(
      'dev.fluttercommunity.plus/package_info',
    );
    const deviceChannel = MethodChannel('minimo_photo/photos');
    const urlChannel = MethodChannel('plugins.flutter.io/url_launcher');
    final pendingVersion = Completer<dynamic>();
    var packageCalls = 0;
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(packageChannel, (call) {
      if (packageCalls++ == 0) return pendingVersion.future;
      throw PlatformException(code: 'UNAVAILABLE');
    });
    messenger.setMockMethodCallHandler(
      deviceChannel,
      (call) async => {
        'systemName': 'iOS',
        'systemVersion': '27.2',
        'model': 'iPhone18,4',
      },
    );
    Uri? launched;
    var failLaunch = false;
    messenger.setMockMethodCallHandler(urlChannel, (call) async {
      launched = Uri.parse((call.arguments as Map)['url'] as String);
      if (failLaunch) throw PlatformException(code: 'NO_MAIL_APP');
      return true;
    });
    MethodCall? clipboard;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') clipboard = call;
      return null;
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(packageChannel, null);
      messenger.setMockMethodCallHandler(deviceChannel, null);
      messenger.setMockMethodCallHandler(urlChannel, null);
      messenger.setMockMethodCallHandler(SystemChannels.platform, null);
    });

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('en'),
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: const InfoScreen(),
      ),
    );
    await tester.pumpAndSettle();
    final report = find.text('report a bug');
    await tester.ensureVisible(report);
    await tester.tap(report);
    await tester.pumpAndSettle();
    expect(
      launched?.queryParameters['body'],
      contains('Application Name: minimo (photo)'),
    );
    expect(
      launched?.queryParameters['body'],
      contains('App Version: unknown\nApp Build: unknown'),
    );
    expect(
      launched?.queryParameters['body'],
      contains('iOS: 27.2\nDevice Model: iPhone18,4'),
    );

    failLaunch = true;
    await tester.tap(report);
    await tester.pumpAndSettle();
    expect(clipboard?.arguments, {'text': 'khlebobul@gmail.com'});
    pendingVersion.complete({
      'appName': 'minimo',
      'packageName': 'minimo',
      'version': '1.1.4',
      'buildNumber': '19',
      'buildSignature': '',
    });
    await tester.pump();
  });
}
