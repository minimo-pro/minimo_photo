import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:minimo_photo/generated/l10n.dart';

void main() {
  test(
    'Russian plurals preserve the count in time and photo messages',
    () async {
      final ru = await S.delegate.load(const Locale('ru'));
      for (final count in [1, 21, 101]) {
        expect(ru.secondsRemaining(count), 'осталась примерно $count секунда');
        expect(ru.minutesRemaining(count), 'осталась примерно $count минута');
        expect(ru.savePhotos(count), 'сохранить $count фото');
        expect(
          ru.savedPhotosToGallery(count),
          '$count фото сохранено в галерею',
        );
      }
      expect(ru.secondsRemaining(22), 'осталось примерно 22 секунды');
      expect(ru.secondsRemaining(11), 'осталось примерно 11 секунд');
    },
  );
}
