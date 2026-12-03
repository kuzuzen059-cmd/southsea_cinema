import 'package:flutter/material.dart';

import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';

class MovieListing extends StatefulWidget {
  final Movie movie;

  const MovieListing({super.key, required this.movie});

  @override
  State<MovieListing> createState() => _MovieListingState();
}

class _MovieListingState extends State<MovieListing> {
  int _ticketQuantity = 0;
  String _bookingMessage = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(appTitle),
      ),
      drawer: const NavDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: cinemaSurface,
            border: Border.all(color: Colors.white10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${widget.movie.title} (${widget.movie.ageRating})',
                style: const TextStyle(
                  color: cinemaFontWhite,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Image.asset(
                widget.movie.posterImagePath,
                width: 130,
                height: 190,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 16),
              const Text(
                'Southsea Cinema Room',
                style: TextStyle(color: cinemaFontWhite, fontSize: 15),
              ),
              const SizedBox(height: 8),
              Text(
                widget.movie.screeningTime,
                style: const TextStyle(color: cinemaFontWhite, fontSize: 15),
              ),
              const SizedBox(height: 16),
              Text(
                widget.movie.synopsis,
                style: const TextStyle(
                  color: cinemaFontWhite,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tickets (${widget.movie.formattedPrice} each)',
                    style:
                        const TextStyle(color: cinemaFontWhite, fontSize: 15),
                  ),
                  DropdownMenu<int>(
                    width: 130,
                    initialSelection: _ticketQuantity,
                    onSelected: (int? value) {
                      if (value != null) {
                        setState(() {
                          _ticketQuantity = value;
                        });
                      }
                    },
                    dropdownMenuEntries: const [
                      DropdownMenuEntry(value: 0, label: '0'),
                      DropdownMenuEntry(value: 1, label: '1'),
                      DropdownMenuEntry(value: 2, label: '2'),
                      DropdownMenuEntry(value: 3, label: '3'),
                      DropdownMenuEntry(value: 4, label: '4'),
                      DropdownMenuEntry(value: 5, label: '5'),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: cinemaBrand,
                  foregroundColor: cinemaFontWhite,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                onPressed: () {
                  if (_ticketQuantity > 0) {
                    final BasketItem item = BasketItem(
                      movie: widget.movie,
                      quantity: _ticketQuantity,
                    );
                    BasketRepository.instance.addItem(item);
                    setState(() {
                      _bookingMessage =
                          'Added $_ticketQuantity ${_ticketQuantity == 1 ? 'ticket' : 'tickets'} to the order';
                    });
                  } else {
                    setState(() {
                      _bookingMessage = 'Please select at least 1 ticket';
                    });
                  }
                },
                child: const Text('Add to order'),
              ),
              if (_bookingMessage.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  _bookingMessage,
                  style: const TextStyle(color: cinemaFontWhite),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
