class CompressionSettings {
  final int? targetBytes;
  final int quality;
  final int? maxDimension;
  final bool keepExif;

  const CompressionSettings({
    this.targetBytes,
    this.quality = 82,
    this.maxDimension = 2560,
    this.keepExif = true,
  });

  CompressionSettings copyWith({
    Object? targetBytes = _unset,
    int? quality,
    Object? maxDimension = _unset,
    bool? keepExif,
  }) {
    return CompressionSettings(
      targetBytes: targetBytes == _unset
          ? this.targetBytes
          : targetBytes as int?,
      quality: quality ?? this.quality,
      maxDimension: maxDimension == _unset
          ? this.maxDimension
          : maxDimension as int?,
      keepExif: keepExif ?? this.keepExif,
    );
  }

  int? targetTotal(Iterable<int> sizes) {
    final limit = targetBytes;
    if (limit == null || limit <= 0) return null;
    var total = 0;
    var needsCompression = false;
    for (final size in sizes) {
      if (size > limit) needsCompression = true;
      total += size.clamp(0, limit);
    }
    return needsCompression ? total : null;
  }

  SimpleCompressionQuality get simpleQuality {
    if (quality >= 90 && maxDimension == null) {
      return SimpleCompressionQuality.high;
    }
    if (quality >= 82 && maxDimension == 2560) {
      return SimpleCompressionQuality.medium;
    }
    return SimpleCompressionQuality.low;
  }

  factory CompressionSettings.forSimpleQuality(
    SimpleCompressionQuality quality,
  ) => switch (quality) {
    SimpleCompressionQuality.high => const CompressionSettings(
      quality: 90,
      maxDimension: null,
    ),
    SimpleCompressionQuality.medium => const CompressionSettings(),
    SimpleCompressionQuality.low => const CompressionSettings(
      quality: 72,
      maxDimension: 1600,
    ),
  };
}

const _unset = Object();

enum SimpleCompressionQuality { high, medium, low }
