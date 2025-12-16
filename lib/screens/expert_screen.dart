// screens/expert_screen.dart
import 'package:flutter/material.dart';
import '../services/language_service.dart';

class ExpertScreen extends StatelessWidget {
  const ExpertScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(LanguageService.t('expertHelp'))),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Icon(Icons.agriculture, size: 60, color: Colors.green[800]),
                    const SizedBox(height: 10),
                    const Text(
                      'Connect with Agriculture Experts',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Get personalized advice for your crops',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: [
                  _buildExpertCard(
                    'Dr. Ali Ahmed',
                    'Wheat & Rice Specialist',
                    '+92 300 1234567',
                    Icons.phone,
                    Colors.green,
                    () {
                      Navigator.pushNamed(
                        context,
                        '/chat',
                        arguments: {
                          'name': 'Dr. Ali Ahmed',
                          'specialization': 'Wheat & Rice Specialist',
                          'contact': '+92 300 1234567',
                        },
                      );
                    },
                  ),
                  _buildExpertCard(
                    'Sarah Khan',
                    'Vegetable Crops Expert',
                    '+92 301 2345678',
                    Icons.message,
                    Colors.blue,
                    () {
                      Navigator.pushNamed(
                        context,
                        '/chat',
                        arguments: {
                          'name': 'Sarah Khan',
                          'specialization': 'Vegetable Crops Expert',
                          'contact': '+92 301 2345678',
                        },
                      );
                    },
                  ),
                  _buildExpertCard(
                    'Agricultural Dept. Helpline',
                    'Government Support',
                    '0800-12345',
                    Icons.support_agent,
                    Colors.orange,
                    () {
                      Navigator.pushNamed(
                        context,
                        '/chat',
                        arguments: {
                          'name': 'Agricultural Dept. Helpline',
                          'specialization': 'Government Support',
                          'contact': '0800-12345',
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpertCard(
    String name,
    String specialization,
    String contact,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(specialization), Text(contact)],
        ),
        trailing: const Icon(Icons.arrow_forward),
      ),
    );
  }
}
