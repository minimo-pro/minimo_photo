class Utils {
  static const bytesPerKb = 1000;
  static const bytesPerMb = bytesPerKb * 1000;
  static const bytesPerGb = bytesPerMb * 1000;

  static String formatSize(int bytes) {
    if (bytes < bytesPerKb) return '$bytes B';
    if (bytes < bytesPerMb) {
      return '${(bytes / bytesPerKb).toStringAsFixed(1)} KB';
    }
    if (bytes < bytesPerGb) {
      return '${(bytes / bytesPerMb).toStringAsFixed(1)} MB';
    }
    return '${(bytes / bytesPerGb).toStringAsFixed(1)} GB';
  }

  static String savingsPercent(int original, int compressed) {
    return ((1 - compressed / original) * 100).toStringAsFixed(1);
  }
}
