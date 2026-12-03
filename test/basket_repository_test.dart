import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';

const Movie testMovie1 = Movie(
  id: 'phantom',
  title: 'THE PHANTOM OF THE OPERA',
  synopsis: 'Classic silent horror screening.',
  ageRating: '12A',
  screeningTime: 'Sunday 4 Oct 2026 15:00',
  ticketPrice: 6.00,
  posterImagePath: 'assets/images/tasm.jpg',
);

const Movie testMovie2 = Movie(
  id: 'halloween',
  title: 'HALLOWEEN 1978',
  synopsis: 'Classic horror screening.',
  ageRating: '15',
  screeningTime: 'Wednesday 7 Oct 2026 19:00',
  ticketPrice: 6.00,
  posterImagePath: 'assets/images/tasm2.jpg',
);

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  group('BasketItem tests', () {
    test('lineTotal multiplies ticketPrice by quantity', () {
      const BasketItem item = BasketItem(
        movie: testMovie1,
        quantity: 3,
      );

      expect(item.lineTotal, 18.00);
    });
  });

  group('BasketRepository tests', () {
    test('starts with empty basket and zero totals', () {
      final BasketRepository basket = BasketRepository.instance;

      expect(basket.getItems().length, 0);
      expect(basket.getTotalItems(), 0);
      expect(basket.totalItemCount, 0);
      expect(basket.getSubtotal(), 0.0);
      expect(basket.getServiceCharge(), 0.0);
      expect(basket.getTotalDue(), 0.0);
    });

    test('adds items and calculates subtotal, service charge, and total due',
        () {
      final BasketRepository basket = BasketRepository.instance;

      const BasketItem item1 = BasketItem(
        movie: testMovie1,
        quantity: 2,
      );
      const BasketItem item2 = BasketItem(
        movie: testMovie2,
        quantity: 3,
      );

      basket.addItem(item1);
      basket.addItem(item2);

      expect(basket.getItems().length, 2);
      expect(basket.getTotalItems(), 5);
      expect(basket.totalItemCount, 5);
      expect(basket.getSubtotal(), 30.00);
      expect(basket.getServiceCharge(), 4.00);
      expect(basket.getTotalDue(), 34.00);
    });

    test('removes items correctly and resets totals when empty', () {
      final BasketRepository basket = BasketRepository.instance;

      const BasketItem item = BasketItem(
        movie: testMovie1,
        quantity: 2,
      );

      basket.addItem(item);
      expect(basket.getItems().length, 1);

      basket.removeItem(0);
      expect(basket.getItems().length, 0);
      expect(basket.getSubtotal(), 0.0);
      expect(basket.getServiceCharge(), 0.0);
      expect(basket.getTotalDue(), 0.0);
    });

    test('clear removes all items from the basket', () {
      final BasketRepository basket = BasketRepository.instance;

      basket.addItem(const BasketItem(movie: testMovie1, quantity: 1));
      basket.addItem(const BasketItem(movie: testMovie2, quantity: 2));
      expect(basket.getItems().length, 2);

      basket.clear();
      expect(basket.getItems(), isEmpty);
      expect(basket.totalItemCount, 0);
      expect(basket.getTotalDue(), 0.0);
    });
  });
}
