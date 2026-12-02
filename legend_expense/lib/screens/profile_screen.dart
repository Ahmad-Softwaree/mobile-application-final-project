import 'package:flutter/material.dart';
import '../models/profile.dart';
import '../theme.dart';
import '../widgets/app_text_field.dart';
import '../widgets/info_row.dart';

class ProfileScreen extends StatefulWidget {
  final Profile profile;
  final void Function(Profile updated) onSave;
  final VoidCallback onBack;

  const ProfileScreen({
    super.key,
    required this.profile,
    required this.onSave,
    required this.onBack,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _editing = false;
  String _error = '';
  late TextEditingController _name;
  late TextEditingController _email;
  late TextEditingController _username;
  late TextEditingController _phone;
  late TextEditingController _password;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController();
    _email = TextEditingController();
    _username = TextEditingController();
    _phone = TextEditingController();
    _password = TextEditingController();
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _username.dispose();
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  void _startEditing() {
    final p = widget.profile;
    _name.text = p.name;
    _email.text = p.email;
    _username.text = p.username;
    _phone.text = p.phone;
    _password.text = p.password;
    setState(() {
      _error = '';
      _editing = true;
    });
  }

  void _save() {
    if (_name.text.trim().isEmpty ||
        _username.text.trim().isEmpty ||
        _password.text.isEmpty) {
      setState(() => _error = 'Name, username and password are required.');
      return;
    }
    widget.onSave(
      Profile(
        name: _name.text.trim(),
        email: _email.text.trim(),
        username: _username.text.trim(),
        phone: _phone.text.trim(),
        password: _password.text,
      ),
    );
    setState(() => _editing = false);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.profile;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: widget.onBack,
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('My Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: 96,
              height: 96,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFF6C4DF6), Color(0xFF9B6BFF)],
                ),
              ),
              child: Text(
                p.name.isEmpty ? '?' : p.name[0].toUpperCase(),
                style: const TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            // Conditional rendering: view mode or edit mode.
            if (!_editing) ...[
              InfoRow(label: 'Full name', value: p.name),
              InfoRow(label: 'Email', value: p.email),
              InfoRow(label: 'Username', value: p.username),
              InfoRow(label: 'Phone', value: p.phone),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _startEditing,
                  child: const Text('Update Profile'),
                ),
              ),
            ] else ...[
              AppTextField(label: 'Full name', controller: _name),
              AppTextField(
                label: 'Email',
                controller: _email,
                keyboardType: TextInputType.emailAddress,
              ),
              AppTextField(label: 'Username', controller: _username),
              AppTextField(
                label: 'Phone',
                controller: _phone,
                keyboardType: TextInputType.phone,
              ),
              AppTextField(
                label: 'Password',
                controller: _password,
                obscure: true,
              ),
              if (_error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(_error,
                      style: const TextStyle(
                          color: AppColors.red, fontWeight: FontWeight.w600)),
                ),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _save,
                  child: const Text('Save Changes'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: OutlinedButton(
                  onPressed: () => setState(() => _editing = false),
                  child: const Text('Cancel'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
