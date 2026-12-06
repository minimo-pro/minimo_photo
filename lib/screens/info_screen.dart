import 'dart:io';
import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_icons.dart';
import '../generated/l10n.dart';
import '../theme/app_theme.dart';
import '../widgets/app_snack_bar.dart';
import '../widgets/faded_scroll_view.dart';
import '../widgets/pressable.dart';
import '../widgets/video_app_card.dart';

@RoutePage()
class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  static const _email = 'khlebobul@gmail.com';
  static const _appStoreAppId = '6822256099';
  static const _appStoreAppUrl =
      'https://apps.apple.com/us/app/minimo-photo-compressor/id6822256099';
  static final _appStoreApps = Uri.parse(
    'https://apps.apple.com/developer/gleb-shalimov/id1775466597',
  );
  static final _googlePlayApps = Uri.parse(
    'https://play.google.com/store/apps/developer?id=Gleb+Shalimov&hl=en',
  );
  static final _links = <String, Uri>{
    'project': Uri.parse('https://minimo-photo.vercel.app'),
    'github': Uri.parse('https://github.com/minimo-pro/minimo_photo'),
    'x': Uri.parse('https://x.com/khlebobul'),
    'threads': Uri.parse('https://www.threads.com/@khlebobul'),
  };

  Future<void> _open(String link) =>
      launchUrl(_links[link]!, mode: LaunchMode.externalApplication);

  Future<void> _openOtherApps() => launchUrl(
    Platform.isIOS ? _appStoreApps : _googlePlayApps,
    mode: LaunchMode.externalApplication,
  );

  Future<void> _rateApp() async {
    await launchUrl(
      Uri.parse(
        Platform.isIOS
            ? 'https://apps.apple.com/app/id$_appStoreAppId?action=write-review'
            : 'https://play.google.com/store/apps/details?id=com.khlebobul.minimo_photo',
      ),
      mode: LaunchMode.externalApplication,
    );
  }

  Future<void> _shareApp(BuildContext context) async {
    final renderBox = context.findRenderObject() as RenderBox?;
    await SharePlus.instance.share(
      ShareParams(
        text: S.of(context).shareAppText(_appStoreAppUrl),
        sharePositionOrigin: renderBox == null
            ? null
            : renderBox.localToGlobal(Offset.zero) & renderBox.size,
      ),
    );
  }

  Future<void> _sendEmail(BuildContext context, {String? subject}) async {
    final strings = S.of(context);
    PackageInfo? info;
    try {
      info = await PackageInfo.fromPlatform();
    } on Exception {
      // Package diagnostics must not prevent composing a message.
    }
    Map<String, String>? device;
    try {
      device = await const MethodChannel('minimo_photo/photos')
          .invokeMapMethod<String, String>('getDeviceInfo');
    } on Exception {
      // Device diagnostics must not prevent composing a message.
    }
    final body =
        '\n\n'
        'Application Name: ${info?.appName ?? strings.appName}\n'
        '${device?['systemName'] ?? (Platform.isIOS ? 'iOS' : 'Android')}: '
        '${device?['systemVersion'] ?? 'unknown'}\n'
        'Device Model: ${device?['model'] ?? 'unknown'}\n'
        'App Version: ${info?.version ?? 'unknown'}\n'
        'App Build: ${info?.buildNumber ?? 'unknown'}';
    final uri = Uri(
      scheme: 'mailto',
      path: _email,
      query: [
        'subject=${Uri.encodeComponent(subject ?? 'feedback ${strings.appName}')}',
        'body=${Uri.encodeComponent(body)}',
      ].join('&'),
    );

    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    } on Exception {
      // Copy the address when the platform cannot open a mail app.
    }

    await Clipboard.setData(const ClipboardData(text: _email));
    if (!context.mounted) return;
    AppSnackBar.show(context, message: strings.emailCopied);
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final theme = AppTheme.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 12, 4),
              child: Row(
                children: [
                  Expanded(child: const _VersionIndicator()),
                  Pressable(
                    child: IconButton(
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      splashColor: Colors.transparent,
                      onPressed: context.maybePop,
                      icon: SvgPicture.asset(
                        AppIcons.close,
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(
                          theme.iconColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: FadedScrollView(
                padding: EdgeInsets.fromLTRB(
                  20,
                  12,
                  20,
                  math.max(36, MediaQuery.viewPaddingOf(context).bottom),
                ),
                child: Column(
                  children: [
                    Text(
                      strings.aboutStory,
                      style: textTheme.bodyLarge?.copyWith(
                        color: theme.secondaryTextColor,
                        fontSize: 18,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _CompressionExplanation(strings: strings),
                    const SizedBox(height: 18),
                    _InfoLink(title: strings.rateTheApp, onTap: _rateApp),
                    _InfoLink(
                      title: strings.shareWithFriends,
                      onTap: () => _shareApp(context),
                    ),
                    _InfoLink(
                      title: strings.reportBug,
                      onTap: () => _sendEmail(
                        context,
                        subject: '${strings.appName} — ${strings.reportBug}',
                      ),
                    ),
                    _InfoLink(
                      title: strings.myOtherApps,
                      onTap: _openOtherApps,
                    ),
                    const SizedBox(height: 12),
                    const VideoAppCard(),
                    const SizedBox(height: 16),
                    Text(
                      strings.openSourceNote,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge?.copyWith(
                        color: theme.secondaryTextColor,
                        fontSize: 17,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _InfoLink(title: 'github', onTap: () => _open('github')),
                    _InfoLink(title: 'x', onTap: () => _open('x')),
                    _InfoLink(title: 'threads', onTap: () => _open('threads')),
                    _InfoLink(
                      title: strings.email,
                      onTap: () => _sendEmail(context),
                    ),
                    _InfoLink(
                      title: strings.website,
                      onTap: () => _open('project'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompressionExplanation extends StatelessWidget {
  final S strings;

  const _CompressionExplanation({required this.strings});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.howCompressionWorksTitle,
          style: textTheme.titleLarge?.copyWith(fontSize: 22),
        ),
        const SizedBox(height: 10),
        Text(
          strings.howCompressionWorksBody,
          style: textTheme.bodyLarge?.copyWith(
            color: theme.secondaryTextColor,
            fontSize: 17,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _VersionIndicator extends StatefulWidget {
  const _VersionIndicator();

  @override
  State<_VersionIndicator> createState() => _VersionIndicatorState();
}

class _VersionIndicatorState extends State<_VersionIndicator> {
  String? _version;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) setState(() => _version = info.version);
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '${S.of(context).appName}${_version == null ? '' : ' $_version'}',
      style: Theme.of(context).textTheme.headlineSmall
          ?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
    );
  }
}

class _InfoLink extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const _InfoLink({required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Pressable(
        child: Material(
          color: theme.frameBackgroundColor,
          borderRadius: BorderRadius.circular(13),
          child: InkWell(
            onTap: onTap ?? () {},
            overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            borderRadius: BorderRadius.circular(13),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(title, style: const TextStyle(fontSize: 20)),
                  ),
                  SvgPicture.asset(
                    AppIcons.arrowForward,
                    width: 18,
                    height: 18,
                    colorFilter: ColorFilter.mode(
                      theme.iconColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
