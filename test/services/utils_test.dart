import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_photo/services/utils.dart';

void main() {
  test('file sizes use decimal thresholds and one fractional digit', () {
    expect(Utils.formatSize(999), '999 B');
    expect(Utils.formatSize(1000), '1.0 KB');
    expect(Utils.formatSize(1500), '1.5 KB');
    expect(Utils.formatSize(1_000_000), '1.0 MB');
    expect(Utils.formatSize(20_500_000), '20.5 MB');
    expect(Utils.formatSize(1_000_000_000), '1.0 GB');
    expect(Utils.formatSize(1_250_000_000), '1.3 GB');
  });
}
