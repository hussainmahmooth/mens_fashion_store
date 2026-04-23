import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../widgets/common_widgets.dart';

/// MAHMOOTH Address Book Screen
/// Implements "Noir Editorial" style with tonal layering and no-line rule
class AddressBookScreen extends StatelessWidget {
  const AddressBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(title: 'ADDRESS BOOK', showBackButton: true),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        children: [
          Text('SAVED ADDRESSES', style: AppTextStyles.labelCaps.copyWith(color: AppColors.primary)),
          const SizedBox(height: 24),
          _buildAddressTile(
            context,
            'HOME',
            '123 King Fahd Road, Al Olaya District, Riyadh, 12214, Saudi Arabia',
            isDefault: true,
          ),
          const SizedBox(height: 16),
          _buildAddressTile(
            context,
            'OFFICE',
            'Building 45, Tech Park, King Abdullah Road, Riyadh, 11564, Saudi Arabia',
          ),
          const SizedBox(height: 48),
          GoldButton(
            label: 'ADD NEW ADDRESS',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Feature coming soon to the atelier'),
                  backgroundColor: AppColors.surfaceContainerHigh,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAddressTile(BuildContext context, String label, String address, {bool isDefault = false}) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        // No-Line Rule: Removed borders
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(label, style: AppTextStyles.h4),
              if (isDefault) ...[
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text('DEFAULT', style: AppTextStyles.labelCaps.copyWith(color: AppColors.primary, fontSize: 9)),
                ),
              ],
              const Spacer(),
              GestureDetector(
                onTap: () {},
                child: const Icon(Icons.more_vert_rounded, size: 20, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            address, 
            style: AppTextStyles.bodyMedium.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}
