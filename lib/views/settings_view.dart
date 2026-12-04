import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/user_settings.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class SettingsView extends StatefulWidget {
  static const String addressKey = 'settings_address';
  static const String emailKey = 'settings_email';
  static const String patronNumberKey = 'settings_patron_number';
  static const String receiveNewsKey = 'settings_receive_news';

  final SharedPreferencesAsync? preferences;

  const SettingsView({super.key, this.preferences});

  @override
  State<SettingsView> createState() {
    return _SettingsViewState();
  }
}

class _SettingsViewState extends State<SettingsView> {
  late final SharedPreferencesAsync _prefs;
  late TextEditingController _addressController;
  late TextEditingController _emailController;
  late TextEditingController _patronNumberController;

  bool _receiveNews = false;
  String _confirmationMessage = '';

  @override
  void initState() {
    super.initState();
    _prefs = widget.preferences ?? SharedPreferencesAsync();
    _addressController = TextEditingController();
    _emailController = TextEditingController();
    _patronNumberController = TextEditingController();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final String? savedAddress = await _prefs.getString(
      SettingsView.addressKey,
    );
    final String? savedEmail = await _prefs.getString(
      SettingsView.emailKey,
    );
    final String? savedPatronNumber = await _prefs.getString(
      SettingsView.patronNumberKey,
    );
    final bool? savedReceiveNews = await _prefs.getBool(
      SettingsView.receiveNewsKey,
    );

    if (!mounted) {
      return;
    }

    _addressController.text = savedAddress ?? '';
    _emailController.text = savedEmail ?? '';
    _patronNumberController.text = savedPatronNumber ?? '';

    setState(() {
      _receiveNews = savedReceiveNews ?? false;
    });
  }

  @override
  void dispose() {
    _addressController.dispose();
    _emailController.dispose();
    _patronNumberController.dispose();
    super.dispose();
  }

  Future<void> _saveSettings() async {
    final UserSettings settings = UserSettings(
      address: _addressController.text.trim(),
      email: _emailController.text.trim(),
      patronNumber: _patronNumberController.text.trim(),
      receiveNews: _receiveNews,
    );

    await _prefs.setString(SettingsView.addressKey, settings.address);
    await _prefs.setString(SettingsView.emailKey, settings.email);
    await _prefs.setString(SettingsView.patronNumberKey, settings.patronNumber);
    await _prefs.setBool(SettingsView.receiveNewsKey, settings.receiveNews);

    if (!mounted) {
      return;
    }

    final String identifier = settings.patronNumber.isNotEmpty
        ? 'Patron #${settings.patronNumber}'
        : settings.email;

    setState(() {
      _confirmationMessage = identifier.isNotEmpty
          ? 'Settings saved for $identifier'
          : 'Settings saved';
    });
  }

  void _cancelChanges() {
    _addressController.clear();
    _emailController.clear();
    _patronNumberController.clear();
    setState(() {
      _receiveNews = false;
      _confirmationMessage = '';
    });
  }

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Settings',
              style: TextStyle(
                color: cinemaFontWhite,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Address',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _addressController,
              maxLines: 4,
              style: const TextStyle(color: cinemaFontWhite),
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: 'Enter your address',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  tooltip: 'Clear address',
                  onPressed: () {
                    _addressController.clear();
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Email Address',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(color: cinemaFontWhite),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter your email',
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Patron Number',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _patronNumberController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: cinemaFontWhite),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter your patron number',
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Preferences',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Receive news by email',
                    style: TextStyle(color: cinemaFontWhite),
                  ),
                ),
                Switch(
                  value: _receiveNews,
                  activeThumbColor: cinemaBrand,
                  onChanged: (bool value) {
                    setState(() {
                      _receiveNews = value;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: cinemaSurface,
                    foregroundColor: cinemaFontWhite,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  onPressed: _cancelChanges,
                  child: const Text('CANCEL'),
                ),
                const SizedBox(width: 16),
                PrimaryButton(
                  label: 'SAVE SETTINGS',
                  onPressed: _saveSettings,
                ),
              ],
            ),
            if (_confirmationMessage.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                _confirmationMessage,
                style: const TextStyle(
                  color: cinemaFontWhite,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
