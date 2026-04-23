import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../widgets/common_widgets.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Order Delivered',
        'body': 'Your order #ORD-2024-001 has been delivered successfully.',
        'time': '2h ago',
        'icon': Icons.local_shipping_rounded,
        'color': AppColors.success,
        'isUnread': true,
      },
      {
        'title': 'Price Drop Alert',
        'body': 'A product in your wishlist is now on sale! Check it out.',
        'time': '5h ago',
        'icon': Icons.sell_rounded,
        'color': AppColors.accent,
        'isUnread': true,
      },
      {
        'title': 'New Collection',
        'body': 'The Summer Essentials collection is now live.',
        'time': '1d ago',
        'icon': Icons.new_releases_rounded,
        'color': AppColors.info,
        'isUnread': false,
      },
      {
        'title': 'Payment Confirmed',
        'body': 'We received your payment for order #ORD-2024-001.',
        'time': '2d ago',
        'icon': Icons.check_circle_rounded,
        'color': AppColors.success,
        'isUnread': false,
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(title: 'Notifications', showBackButton: true),
      body: notifications.isEmpty
          ? _buildEmptyState()
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final n = notifications[i];
                return _NotificationTile(notification: n);
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.notifications_off_outlined, size: 64, color: AppColors.textHint),
          const SizedBox(height: 16),
          Text('No notifications yet', style: AppTextStyles.h3),
          const SizedBox(height: 8),
          Text('Stay tuned for updates on your orders', style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final Map<String, dynamic> notification;
  const _NotificationTile({required this.notification});

  @override
  Widget build(BuildContext context) {
    final bool isUnread = notification['isUnread'];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnread ? AppColors.surfaceLight : AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isUnread ? AppColors.accent.withOpacity(0.3) : AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: notification['color'].withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(notification['icon'], color: notification['color'], size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(notification['title'], style: AppTextStyles.h4),
                    Text(notification['time'], style: AppTextStyles.bodySmall),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  notification['body'],
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          if (isUnread)
            Container(
              margin: const EdgeInsets.only(left: 8, top: 4),
              width: 8,
              height: 8,
              decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
            ),
        ],
      ),
    );
  }
}
