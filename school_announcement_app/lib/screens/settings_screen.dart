import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          _buildSettingsItem(Icons.person_outline, 'Account', () {
            _showPlaceholderDialog(context, 'Account Settings');
          }),
          _buildSettingsItem(Icons.notifications_none, 'Notifications', () {
            _showPlaceholderDialog(context, 'Notification Settings');
          }),
          _buildSettingsItem(Icons.palette_outlined, 'Appearance', () {
            _showPlaceholderDialog(context, 'Appearance Settings');
          }),
          _buildSettingsItem(Icons.lock_outline, 'Privacy & Security', () {
            _showPlaceholderDialog(context, 'Privacy & Security Settings');
          }),
          _buildSettingsItem(Icons.help_outline, 'Help & Support', () {
            _showPlaceholderDialog(context, 'Help & Support');
          }),
          _buildSettingsItem(Icons.info_outline, 'About', () {
            _showPlaceholderDialog(context, 'About');
          }),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(context, '/', (Route<dynamic> route) => false);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  void _showPlaceholderDialog(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: const Text('This feature is coming soon!'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}