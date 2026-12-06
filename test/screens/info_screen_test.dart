import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_photo/generated/l10n.dart';
import 'package:minimo_photo/screens/info_screen.dart';
import 'package:minimo_photo/theme/app_theme.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('About opens bug reports, Threads, and the website', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'minimo',
      packageName: 'minimo',
      version: '1.1.4',
      buildNumber: '19',
      buildSignature: '',
    );
    const deviceChannel = MethodChannel('minimo_photo/photos');
    var failDeviceInfo = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      deviceChannel,
      (call) async {
        expect(call.method, 'getDeviceInfo');
        if (failDeviceInfo) throw PlatformException(code: 'UNAVAILABLE');
        return {
          'systemName': 'iOS',
          'systemVersion': '27.2',
          'model': 'iPhone18,4',
        };
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        deviceChannel,
        null,
      ),
    );
    const expectedBody =
        '\n\n'
        'Application Name: minimo\n'
        'iOS: 27.2\n'
        'Device Model: iPhone18,4\n'
        'App Version: 1.1.4\n'
        'App Build: 19';
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    MethodCall? launched;
    var failLaunch = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      launched = call;
      if (failLaunch) throw PlatformException(code: 'NO_MAIL_APP');
      return true;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('ru'),
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: const InfoScreen(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('что нового'), findsNothing);
    final share = find.text('поделиться с друзьями');
    final report = find.text('сообщить об ошибке');
    await tester.ensureVisible(report);
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(report).dy,
      greaterThan(tester.getTopLeft(share).dy),
    );
    await tester.tap(report);
    await tester.pumpAndSettle();
    expect(launched?.method, 'launch');
    final mail = Uri.parse((launched!.arguments as Map)['url'] as String);
    expect(mail.scheme, 'mailto');
    expect(mail.path, 'khlebobul@gmail.com');
    expect(mail.queryParameters['subject'], endsWith(' — сообщить об ошибке'));
    expect(mail.queryParameters['body'], expectedBody);

    failDeviceInfo = true;
    await tester.tap(report);
    await tester.pumpAndSettle();
    final fallbackMail = Uri.parse(
      (launched!.arguments as Map)['url'] as String,
    );
    expect(
      fallbackMail.queryParameters['body'],
      contains('Device Model: unknown'),
    );
    expect(
      fallbackMail.queryParameters['body'],
      contains('App Version: 1.1.4'),
    );
    failDeviceInfo = false;

    MethodCall? clipboard;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') clipboard = call;
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    failLaunch = true;
    await tester.tap(report);
    await tester.pumpAndSettle();
    expect(clipboard?.arguments, {'text': 'khlebobul@gmail.com'});
    failLaunch = false;

    final threads = find.text('threads');
    await tester.ensureVisible(threads);
    await tester.pumpAndSettle();
    await tester.tap(threads);
    await tester.pumpAndSettle();
    expect(launched?.method, 'launch');
    final arguments = launched!.arguments as Map;
    expect(arguments['url'], 'https://www.threads.com/@khlebobul');
    expect(arguments['useSafariVC'], isFalse);
    expect(arguments['useWebView'], isFalse);

    final email = find.text('почта');
    await tester.ensureVisible(email);
    await tester.pumpAndSettle();
    await tester.tap(email);
    await tester.pumpAndSettle();
    final feedback = Uri.parse((launched!.arguments as Map)['url'] as String);
    expect(feedback.queryParameters['subject'], 'feedback minimo (photo)');
    expect(feedback.queryParameters['body'], expectedBody);

    final website = find.text('вебсайт');
    await tester.ensureVisible(website);
    await tester.pumpAndSettle();
    await tester.tap(website);
    await tester.pumpAndSettle();
    expect(
      (launched!.arguments as Map)['url'],
      'https://minimo-photo.vercel.app',
    );
  });
}
