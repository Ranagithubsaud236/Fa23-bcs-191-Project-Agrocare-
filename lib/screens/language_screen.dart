// screens/language_screen.dart
import 'package:flutter/material.dart';
import '../services/language_service.dart';
import '../utils/constants.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _selectedLanguage = 'en';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppConstants.appStrings[LanguageService
                  .currentLanguage
                  .value]?['selectLanguage'] ??
              'Select Language',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.language),
                title: const Text('English'),
                trailing: _selectedLanguage == 'en'
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : null,
                onTap: () {
                  setState(() {
                    _selectedLanguage = 'en';
                  });
                },
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: ListTile(
                leading: const Icon(Icons.language),
                title: const Text('اردو'),
                trailing: _selectedLanguage == 'ur'
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : null,
                onTap: () {
                  setState(() {
                    _selectedLanguage = 'ur';
                  });
                },
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Apply selection globally
                LanguageService.setLanguage(_selectedLanguage);
                Navigator.pop(context);
              },
              child: Text(
                AppConstants.appStrings[LanguageService
                        .currentLanguage
                        .value]?['selectLanguage'] ??
                    'Apply Language',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
