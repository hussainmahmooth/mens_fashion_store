import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../widgets/common_widgets.dart';

/// MAHMOOTH Order Details Screen
/// Implements "Noir Editorial" style with tonal layering and serif typography
class OrderDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(title: 'ORDER DETAILS', showBackButton: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusHeader(),
            const SizedBox(height: 48),
            Text('ORDERED ITEMS', style: AppTextStyles.labelCaps),
            const SizedBox(height: 24),
            _buildItemsList(),
            const SizedBox(height: 48),
            _buildShippingSection(),
            const SizedBox(height: 48),
            _buildSummarySection(),
            const SizedBox(height: 64),
            GoldButton(
              label: 'REORDER COLLECTION',
              onPressed: () {},
            ),
            const SizedBox(height: 24),
            Center(
              child: TextButton(
                onPressed: () {},
                child: Text('DOWNLOAD INVOICE', style: AppTextStyles.labelCaps.copyWith(color: AppColors.primary)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusHeader() {
    final bool isDelivered = order['status'] == 'Delivered';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(order['orderId'] as String, style: AppTextStyles.h1),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: isDelivered ? AppColors.primary : AppColors.outline,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Text((order['status'] as String).toUpperCase(), 
              style: AppTextStyles.labelCaps.copyWith(color: isDelivered ? AppColors.primary : AppColors.textSecondary)),
          ],
        ),
      ],
    );
  }

  Widget _buildItemsList() {
    return Column(
      children: List.generate(order['items'] as int, (i) {
        final product = MockData.products[i % MockData.products.length];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: AppImage(imageUrl: product.imageUrl, width: 70, height: 80, fit: BoxFit.cover),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name.toUpperCase(), style: AppTextStyles.h4, maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text('QTY: 1 | SIZE: 50', 
                      style: AppTextStyles.labelCaps.copyWith(fontSize: 9, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              Text('\$${product.price.toStringAsFixed(0)}', style: AppTextStyles.priceSmall),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildShippingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('SHIPPING ADDRESS', style: AppTextStyles.labelCaps),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'Ahmad Al-Rashid\n123 King Fahd Road, Al Olaya District\nRiyadh, 12214\nSaudi Arabia',
            style: AppTextStyles.bodyMedium.copyWith(height: 1.8),
          ),
        ),
      ],
    );
  }

  Widget _buildSummarySection() {
    final subtotal = (order['total'] as double) - 25;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _row('SUBTOTAL', '\$${subtotal.toStringAsFixed(0)}'),
          const SizedBox(height: 12),
          _row('SHIPPING', 'COMPLIMENTARY'),
          const SizedBox(height: 12),
          _row('TAX', '\$25'),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(color: AppColors.outlineVariant, height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOTAL', style: AppTextStyles.labelCaps),
              Text('\$${(order['total'] as double).toStringAsFixed(0)}', style: AppTextStyles.price),
            ],
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.labelCaps.copyWith(fontSize: 10, color: AppColors.textSecondary)),
        Text(value, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
      ],
    );
  }
}
