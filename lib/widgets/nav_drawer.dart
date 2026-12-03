import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';

class NavDrawer extends StatelessWidget {
  const NavDrawer({super.key});

  void _navigateTo(BuildContext context, String targetRoute) {
    final NavigatorState navigator = Navigator.of(context);
    final ModalRoute<dynamic>? modalRoute = ModalRoute.of(context);
    final String currentRoute = modalRoute?.settings.name ?? '';

    navigator.pop();

    if (currentRoute != targetRoute) {
      navigator.pushNamed(targetRoute);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: cinemaSurface,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(appTitle, style: cinemaHeaderStyle),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: cinemaBrand),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
            ListTile(
              title: const Text(
                'Home',
                style: TextStyle(color: cinemaFontWhite),
              ),
              onTap: () => _navigateTo(context, '/'),
            ),
            ListTile(
              title: const Text(
                'My Basket',
                style: TextStyle(color: cinemaFontWhite),
              ),
              onTap: () => _navigateTo(context, '/basket'),
            ),
            ListTile(
              title: const Text(
                'My Settings',
                style: TextStyle(color: cinemaFontWhite),
              ),
              onTap: () => _navigateTo(context, '/settings'),
            ),
          ],
        ),
      ),
    );
  }
}
