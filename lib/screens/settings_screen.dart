import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../widgets/common_widgets.dart';
import 'edit_profile_screen.dart';
import 'address_book_screen.dart';
import 'help_support_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _darkMode = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(title: 'Settings', showBackButton: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection('Account'),
          _buildTile(context, Icons.person_outline_rounded, 'Personal Information', 'Name, Email, Phone',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfileScreen()))),
          _buildTile(context, Icons.lock_outline_rounded, 'Security', 'Password, Two-Factor',
              onTap: () => _showFeedback(context, 'Security settings')),
          _buildTile(context, Icons.payment_rounded, 'Payment Methods', 'Visa **** 4321',
              onTap: () => _showFeedback(context, 'Payment methods')),
          
          const SizedBox(height: 24),
          _buildSection('Preferences'),
          _buildSwitchTile(Icons.notifications_none_rounded, 'Push Notifications', _pushNotifications, 
              (v) => setState(() => _pushNotifications = v)),
          _buildSwitchTile(Icons.dark_mode_outlined, 'Dark Mode', _darkMode, 
              (v) => setState(() => _darkMode = v)),
          _buildTile(context, Icons.location_on_outlined, 'Address Book', 'Home, Office',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddressBookScreen()))),
          _buildTile(context, Icons.language_rounded, 'Language', 'English',
              onTap: () => _showFeedback(context, 'Language selection')),
          
          const SizedBox(height: 24),
          _buildSection('Support'),
          _buildTile(context, Icons.help_outline_rounded, 'Help Center', '',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpSupportScreen()))),
          _buildTile(context, Icons.privacy_tip_outlined, 'Privacy Policy', '',
              onTap: () => _showFeedback(context, 'Privacy Policy')),
          _buildTile(context, Icons.info_outline_rounded, 'About Mahmooth', 'Version 1.0.0'),
          
          const SizedBox(height: 32),
          TextButton(
            onPressed: () => _showFeedback(context, 'Account deletion process'),
            child: Text('Delete Account', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  void _showFeedback(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature coming soon!'), backgroundColor: AppColors.surface),
    );
  }

  Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(title, style: AppTextStyles.labelCaps.copyWith(color: AppColors.accent)),
    );
  }

  Widget _buildTile(BuildContext context, IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
    return Card(
      color: AppColors.surface,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: AppColors.textPrimary),
        title: Text(title, style: AppTextStyles.bodyLarge),
        subtitle: subtitle.isNotEmpty ? Text(subtitle, style: AppTextStyles.bodySmall) : null,
        trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSwitchTile(IconData icon, String title, bool value, ValueChanged<bool> onChanged) {
    return Card(
      color: AppColors.surface,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SwitchListTile(
        secondary: Icon(icon, color: AppColors.textPrimary),
        title: Text(title, style: AppTextStyles.bodyLarge),
        value: value,
        activeThumbColor: AppColors.accent,
        onChanged: onChanged,
      ),
    );
  }
}
