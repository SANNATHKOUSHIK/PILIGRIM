
import 'package:flutter/material.dart';
import 'package:piligrim/main.dart'; // Import main.dart to access the theme changer

class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine if the current theme is dark
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Profile Header
          const Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.orange,
                child: Icon(Icons.person, size: 50, color: Colors.white),
              ),
              SizedBox(height: 16),
              Text(
                'Pilgrim User', // Placeholder for user name
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                'user@example.com', // Placeholder for user email
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // App Settings Card
          _buildSettingsCard(
            title: 'App Settings',
            children: [
              _buildSettingsItem(Icons.notifications_outlined, 'Notification Preferences', () {}),
              // Use SwitchListTile for a cleaner implementation
              SwitchListTile(
                secondary: const Icon(Icons.dark_mode_outlined, color: Colors.orange),
                title: const Text('Dark Mode'),
                value: isDarkMode,
                onChanged: (value) {
                  // Call the changeTheme method from MyApp
                  MyApp.of(context).changeTheme(value ? ThemeMode.dark : ThemeMode.light);
                },
                contentPadding: EdgeInsets.zero,
              ),
              _buildSettingsItem(Icons.accessibility_new, 'Accessibility', () {}),
            ],
          ),
          
          // Account Settings Card
          _buildSettingsCard(
            title: 'Account',
            children: [
              _buildSettingsItem(Icons.person_outline, 'Manage Personal Info', () {}),
              _buildSettingsItem(Icons.verified_user_outlined, 'Verified Documents', () {}),
              _buildSettingsItem(Icons.language, 'Language', () {}),
            ],
          ),

          // Data & Payments Card
          _buildSettingsCard(
            title: 'Data & Payments',
            children: [
              _buildSettingsItem(Icons.favorite_border, 'Saved Trips & Favorites', () {}),
              _buildSettingsItem(Icons.payment, 'Payment Methods', () {}),
              _buildSettingsItem(Icons.delete_sweep_outlined, 'Export or Delete Data', () {}),
            ],
          ),

          // Support Card
          _buildSettingsCard(
            title: 'Support',
            children: [
              _buildSettingsItem(Icons.help_outline, 'FAQs & Help Center', () {}),
              _buildSettingsItem(Icons.feedback_outlined, 'Send Feedback', () {}),
            ],
          ),

          // Logout Button
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              icon: const Icon(Icons.logout, color: Colors.red),
              label: const Text('Logout', style: TextStyle(color: Colors.red)),
              onPressed: () { /* TODO: Implement logout functionality */ },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsCard({required String title, required List<Widget> children}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 24),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }
}
