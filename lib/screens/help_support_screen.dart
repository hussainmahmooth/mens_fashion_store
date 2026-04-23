import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../widgets/common_widgets.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(title: 'Help & Support', showBackButton: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('How can we help?', style: AppTextStyles.h2),
          const SizedBox(height: 24),
          _buildSearchSupport(),
          const SizedBox(height: 32),
          _buildSectionTitle('Frequently Asked Questions'),
          _buildFaqTile('How do I track my order?', 'You can track your order in the Profile > Order History section.'),
          _buildFaqTile('What is your return policy?', 'We offer a 30-day return policy for all unworn items in original packaging.'),
          _buildFaqTile('How do I change my shipping address?', 'You can manage your addresses in Settings > Address Book.'),
          
          const SizedBox(height: 32),
          _buildSectionTitle('Contact Us'),
          _buildContactTile(context, Icons.email_outlined, 'Email Support', 'support@mahmouth.com'),
          _buildContactTile(context, Icons.phone_outlined, 'Call Us', '+966 50 000 0000'),
          _buildContactTile(context, Icons.chat_bubble_outline_rounded, 'Live Chat', 'Available 24/7'),
        ],
      ),
    );
  }

  Widget _buildSearchSupport() {
    return const TextField(
      decoration: InputDecoration(
        hintText: 'Search for help...',
        prefixIcon: Icon(Icons.search_rounded, color: AppColors.textHint),
        filled: true,
        fillColor: AppColors.surface,
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(title, style: AppTextStyles.h3),
    );
  }

  Widget _buildFaqTile(String question, String answer) {
    return Card(
      color: AppColors.surface,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        title: Text(question, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(answer, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
          ),
        ],
      ),
    );
  }

  Widget _buildContactTile(BuildContext context, IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: AppColors.accent.withOpacity(0.1), shape: BoxShape.circle),
        child: Icon(icon, color: AppColors.accent, size: 22),
      ),
      title: Text(title, style: AppTextStyles.bodyLarge),
      subtitle: Text(subtitle, style: AppTextStyles.bodySmall),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Starting $title...'), backgroundColor: AppColors.surface),
        );
      },
    );
  }
}
