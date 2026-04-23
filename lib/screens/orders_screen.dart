import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../widgets/common_widgets.dart';
import 'order_details_screen.dart';

/// MAHMOOTH Orders Screen
/// Implements "Noir Editorial" style with tonal layering and no-line rule
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(
        title: 'MY ORDERS',
        showBackButton: true,
      ),
      body: MockData.orderHistory.isEmpty
          ? _buildEmptyOrders(context)
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              itemCount: MockData.orderHistory.length,
              itemBuilder: (context, index) {
                return _OrderHistoryCard(order: MockData.orderHistory[index]);
              },
            ),
    );
  }

  Widget _buildEmptyOrders(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerLow,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shopping_bag_outlined,
                color: AppColors.primary, size: 64),
          ),
          const SizedBox(height: 32),
          Text('NO ORDERS YET', style: AppTextStyles.h2),
          const SizedBox(height: 12),
          Text('BEGIN YOUR JOURNEY WITH OUR ATELIER',
              style: AppTextStyles.labelCaps.copyWith(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _OrderHistoryCard extends StatelessWidget {
  final Map<String, dynamic> order;
  const _OrderHistoryCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => OrderDetailsScreen(order: order)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 24),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(order['orderId'] as String, style: AppTextStyles.h4),
                Text('\$${(order['total'] as double).toStringAsFixed(0)}', style: AppTextStyles.priceSmall),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${order['date']} | ${order['items']} ITEMS'.toUpperCase(),
                  style: AppTextStyles.labelCaps.copyWith(fontSize: 10, color: AppColors.textSecondary),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    (order['status'] as String).toUpperCase(),
                    style: AppTextStyles.labelCaps.copyWith(fontSize: 8, color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
