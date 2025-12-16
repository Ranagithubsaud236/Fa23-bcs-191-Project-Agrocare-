// screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/language_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  bool _loading = true;
  bool _isEditing = false;
  String _userType = '';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    _nameCtrl.text = prefs.getString('user_name') ?? '';
    _phoneCtrl.text = prefs.getString('user_phone') ?? '';
    _emailCtrl.text = prefs.getString('user_email') ?? '';
    _userType = prefs.getString('user_type') ?? '';
    setState(() => _loading = false);
  }

  Future<void> _saveProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', _nameCtrl.text.trim());
    await prefs.setString('user_phone', _phoneCtrl.text.trim());
    await prefs.setString('user_email', _emailCtrl.text.trim());
    if (_userType.isNotEmpty) await prefs.setString('user_type', _userType);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LanguageService.t('profileSaved'))),
      );
      setState(() {
        _isEditing = false;
      });
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(LanguageService.t('appTitle'))),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: _isEditing ? _buildEditForm() : _buildDetailView(),
            ),
    );
  }

  Widget _buildDetailView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          leading: const Icon(Icons.person),
          title: Text(_nameCtrl.text.isNotEmpty ? _nameCtrl.text : '—'),
          subtitle: Text(LanguageService.t('fullName')),
        ),
        ListTile(
          leading: const Icon(Icons.phone),
          title: Text(_phoneCtrl.text.isNotEmpty ? _phoneCtrl.text : '—'),
          subtitle: Text(LanguageService.t('phoneNumberLabel')),
        ),
        ListTile(
          leading: const Icon(Icons.email),
          title: Text(_emailCtrl.text.isNotEmpty ? _emailCtrl.text : '—'),
          subtitle: Text(LanguageService.t('emailLabel')),
        ),
        ListTile(
          leading: const Icon(Icons.badge),
          title: Text(_userType.isNotEmpty ? _userType : '—'),
          subtitle: Text(LanguageService.t('iAm')),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                _isEditing = true;
              });
            },
            child: Text(LanguageService.t('edit') ?? 'Edit'),
          ),
        ),
      ],
    );
  }

  Widget _buildEditForm() {
    return Column(
      children: [
        TextField(
          controller: _nameCtrl,
          decoration: InputDecoration(labelText: LanguageService.t('fullName')),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _phoneCtrl,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: LanguageService.t('phoneNumberLabel'),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: LanguageService.t('emailLabel'),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: _userType.isNotEmpty ? _userType : null,
          decoration: InputDecoration(labelText: LanguageService.t('iAm')),
          items: [
            DropdownMenuItem(
              value: 'Farmer',
              child: Text(LanguageService.t('role_farmer')),
            ),
            DropdownMenuItem(
              value: 'Agriculture Expert',
              child: Text(LanguageService.t('role_expert')),
            ),
            DropdownMenuItem(
              value: 'Student',
              child: Text(LanguageService.t('role_student')),
            ),
            DropdownMenuItem(
              value: 'Researcher',
              child: Text(LanguageService.t('role_researcher')),
            ),
          ],
          onChanged: (v) => setState(() => _userType = v ?? ''),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _saveProfile,
                child: Text(LanguageService.t('save')),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    _isEditing = false;
                    _loadProfile();
                  });
                },
                child: Text(LanguageService.t('cancel')),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
