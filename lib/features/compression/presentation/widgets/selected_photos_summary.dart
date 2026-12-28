import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../constants/app_icons.dart';
import '../../../../generated/l10n.dart';
import '../../../../services/utils.dart';
import '../../../../theme/app_colors.dart';
import '../../../../widgets/app_sheet.dart';
import '../../../../widgets/rolling_counter_text.dart';
import 'selected_photos_preview.dart';

class SelectedPhotosSummary extends StatelessWidget {
  final int selectedCount;
  final List<String?> thumbnailPaths;
  final int originalSize;
  final int? estimatedSize;
  final int? savingsPercent;
  final bool isEstimating;
  final Key? sizeRowKey;
  final bool compact;

  const SelectedPhotosSummary({
    super.key,
    required this.selectedCount,
    required this.thumbnailPaths,
    required this.originalSize,
    required this.estimatedSize,
    required this.savingsPercent,
    this.isEstimating = false,
    this.sizeRowKey,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);

    return Column(
      children: [
        SelectedPhotosPreview(
          selectedCount: selectedCount,
          thumbnailPaths: thumbnailPaths,
          scale: compact ? 0.82 : 1,
        ),
        SizedBox(height: compact ? 0 : 4),
        SizedBox(
          key: sizeRowKey,
          width: double.infinity,
          child: Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      tooltip: strings.photoSizeHelpTitle,
                      icon: SvgPicture.asset(
                        AppIcons.info,
                        width: 20,
                        colorFilter: ColorFilter.mode(
                          Theme.of(context).colorScheme.onSurface,
                          BlendMode.srcIn,
                        ),
                      ),
                      onPressed: () => showAppContentSheet<void>(
                        context: context,
                        child: Flexible(
                          child: SafeArea(
                            top: false,
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.all(22),
                              child: Text(
                                Theme.of(context).platform == TargetPlatform.iOS
                                    ? '${strings.photoSizeHelpBody}\n\n${strings.livePhotoSizeHelp}'
                                    : strings.photoSizeHelpBody,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          Utils.formatSize(originalSize).toLowerCase(),
                          maxLines: 1,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: compact ? 23 : 28,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: compact ? 10 : 13),
              SizedBox(
                width: compact ? 24 : 29,
                height: compact ? 20 : 24,
                child: SvgPicture.asset(
                  AppIcons.arrowForward,
                  width: compact ? 24 : 29,
                  height: compact ? 20 : 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.onSurface,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(width: compact ? 10 : 13),
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: SizedBox(
                      height: (compact ? 23.0 : 28.0) * 1.8,
                      child: AnimatedOpacity(
                        opacity: isEstimating ? 0.45 : 1,
                        duration: const Duration(milliseconds: 180),
                        child: estimatedSize == null
                            ? Center(
                                child: Text(
                                  isEstimating ? '…' : '—',
                                  style: TextStyle(
                                    color: CompressionUiColors.red,
                                    fontSize: compact ? 23 : 28,
                                  ),
                                ),
                              )
                            : RollingCounterText(
                                value: estimatedSize!,
                                formatter: (value) =>
                                    Utils.formatSize(value.toInt())
                                        .toLowerCase(),
                                style: TextStyle(
                                  color: CompressionUiColors.red,
                                  fontSize: compact ? 23 : 28,
                                  height: 1,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: compact ? 10 : 18),
        SizedBox(
          height: compact ? 64 : 76,
          child: AnimatedOpacity(
            opacity: isEstimating ? 0.45 : 1,
            duration: const Duration(milliseconds: 180),
            child: savingsPercent == null
                ? const SizedBox.shrink()
                : savingsPercent == 0
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      strings.noSavingsHint,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: CompressionUiColors.red,
                        fontSize: compact ? 16 : 18,
                        height: 1.2,
                      ),
                    ),
                  )
                : Column(
                    children: [
                      RollingCounterText(
                        value: savingsPercent!,
                        formatter: (value) => '${value.toInt()}%',
                        style: TextStyle(
                          color: CompressionUiColors.red,
                          fontSize: compact ? 22 : 27,
                          height: 0.9,
                        ),
                      ),
                      Text(
                        strings.smaller,
                        style: TextStyle(
                          color: CompressionUiColors.red,
                          fontSize: compact ? 16 : 19,
                          height: 1.15,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
