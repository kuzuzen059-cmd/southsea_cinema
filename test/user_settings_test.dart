import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/user_settings.dart';

void main() {
  group('UserSettings model tests', () {
    test(
        'UserSettings defaults to empty strings and false newsletter preference',
        () {
      const UserSettings settings = UserSettings();

      expect(settings.address, isEmpty);
      expect(settings.email, isEmpty);
      expect(settings.patronNumber, isEmpty);
      expect(settings.receiveNews, isFalse);
    });

    test('UserSettings stores configured profile values', () {
      const UserSettings settings = UserSettings(
        address: 'Buckingham Building, Lion Terrace, Portsmouth PO1 3HE',
        email: 'alex@example.com',
        patronNumber: '1234',
        receiveNews: true,
      );

      expect(
        settings.address,
        'Buckingham Building, Lion Terrace, Portsmouth PO1 3HE',
      );
      expect(settings.email, 'alex@example.com');
      expect(settings.patronNumber, '1234');
      expect(settings.receiveNews, isTrue);
    });
  });
}
