import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // State variables for settings
  bool _orderUpdates = true;
  bool _promotions = false;
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: const Color(0xFF1565C0),
      ),
      body: ListView(
        children: [
          _buildSectionHeader('Notifications'),
          _buildSwitchTile(
            title: 'Order Updates',
            subtitle: 'Get notified about your order status',
            value: _orderUpdates,
            onChanged: (val) {
              setState(() => _orderUpdates = val);
            },
          ),
          _buildSwitchTile(
            title: 'Promotions & Offers',
            subtitle: 'Receive updates on discounts and new offers',
            value: _promotions,
            onChanged: (val) {
              setState(() => _promotions = val);
            },
          ),
          const Divider(),
          _buildSectionHeader('Appearance'),
          _buildSwitchTile(
            title: 'Dark Mode',
            subtitle: 'Enable a dark theme for the app',
            value: _isDarkMode,
            onChanged: (val) {
              setState(() => _isDarkMode = val);
              // TODO: Implement theme switching logic
            },
          ),
          const Divider(),
          _buildSectionHeader('Account'),
          _buildNavigationTile(
            title: 'Edit Profile',
            icon: Icons.person_outline,
            onTap: () {
              // TODO: Navigate to Edit Profile Screen
            },
          ),
          _buildNavigationTile(
            title: 'Change Password',
            icon: Icons.lock_outline,
            onTap: () {
              // TODO: Navigate to Change Password Screen
            },
          ),
          const Divider(),
          _buildSectionHeader('Legal'),
          _buildNavigationTile(
            title: 'Terms of Service',
            icon: Icons.description_outlined,
            onTap: () {
              // TODO: Show Terms of Service
            },
          ),
          _buildNavigationTile(
            title: 'Privacy Policy',
            icon: Icons.privacy_tip_outlined,
            onTap: () {
              // TODO: Show Privacy Policy
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Colors.grey.shade600,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.grey.shade600)),
      value: value,
      onChanged: onChanged,
      activeColor: const Color(0xFF1565C0),
    );
  }

  Widget _buildNavigationTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey.shade700),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
