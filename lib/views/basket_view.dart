import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class BasketView extends StatefulWidget {
  const BasketView({super.key});

  @override
  State<BasketView> createState() {
    return _BasketViewState();
  }
}

class _BasketViewState extends State<BasketView> {
  String _confirmationMessage = '';

  Widget _buildEmptyState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 32.0),
        child: Text(
          'Your basket is empty',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildLineItem(
    BasketRepository basket,
    BasketItem item,
    int index,
  ) {
    final String ticketLabel =
        item.quantity == 1 ? '1 Ticket' : '${item.quantity} Tickets';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              ticketLabel,
              style: const TextStyle(
                color: cinemaBrand,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 4,
            child: Text(
              '${item.quantity} Standard\n'
              '${item.movie.title}, ${item.movie.screeningTime}',
              style: const TextStyle(color: cinemaFontWhite),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '£${item.lineTotal.toStringAsFixed(2)}',
            style: const TextStyle(
              color: cinemaFontWhite,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            color: cinemaBrand,
            child: IconButton(
              icon: const Icon(Icons.delete_outline, color: cinemaFontWhite),
              tooltip: 'Remove item',
              onPressed: () {
                setState(() {
                  basket.removeItem(index);
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalRow(String label, String value, {bool emphasise = false}) {
    final TextStyle style = emphasise
        ? const TextStyle(
            color: cinemaFontWhite,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          )
        : const TextStyle(color: cinemaFontWhite);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }

  Widget _buildBasketList(BasketRepository basket, List<BasketItem> items) {
    final List<Widget> children = [
      const Text(
        'MY ORDER',
        style: TextStyle(
          color: cinemaFontWhite,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 16),
      const Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              'Item',
              style: TextStyle(
                color: cinemaFontWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            flex: 4,
            child: Text(
              'Details',
              style: TextStyle(
                color: cinemaFontWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 8),
          Text(
            'Price',
            style: TextStyle(
              color: cinemaFontWhite,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 60),
        ],
      ),
      const Divider(color: Colors.white24),
    ];

    for (int index = 0; index < items.length; index++) {
      children.add(_buildLineItem(basket, items[index], index));
    }

    children.addAll([
      const Divider(color: Colors.white24),
      const SizedBox(height: 12),
      _buildTotalRow(
        'Service Charge',
        '£${basket.getServiceCharge().toStringAsFixed(2)}',
      ),
      _buildTotalRow(
        'Total Due',
        '£${basket.getTotalDue().toStringAsFixed(2)}',
        emphasise: true,
      ),
      const SizedBox(height: 24),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PrimaryButton(
            label: 'UPDATE ORDER',
            onPressed: () {
              Navigator.pushNamed(context, '/');
            },
          ),
          PrimaryButton(
            label: 'BUY TICKETS',
            onPressed: () {
              setState(() {
                basket.clear();
                _confirmationMessage = 'Thanks, your tickets are booked';
              });
            },
          ),
        ],
      ),
    ]);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  @override
  Widget build(BuildContext context) {
    final BasketRepository basket = BasketRepository.instance;
    final List<BasketItem> items = basket.getItems();

    final Widget content;
    if (items.isEmpty) {
      if (_confirmationMessage.isNotEmpty) {
        content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEmptyState(),
            const SizedBox(height: 12),
            Text(
              _confirmationMessage,
              style: const TextStyle(
                color: cinemaFontWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );
      } else {
        content = _buildEmptyState();
      }
    } else {
      content = _buildBasketList(basket, items);
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(appTitle),
      ),
      drawer: const NavDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: content,
      ),
    );
  }
}
