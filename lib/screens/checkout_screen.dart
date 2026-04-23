import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../widgets/common_widgets.dart';

/// MAHMOOTH Checkout Screen
/// Implements "Noir Editorial" style with tonal sectioning and "Quiet Entry" inputs
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _currentStep = 0;
  int _selectedPayment = 0;
  bool _isPlacingOrder = false;

  final _nameCtrl = TextEditingController(text: 'Ahmad Al-Rashid');
  final _phoneCtrl = TextEditingController(text: '+966 50 123 4567');
  final _addressCtrl = TextEditingController(text: '123 King Fahd Road, Al Olaya');
  final _cityCtrl = TextEditingController(text: 'Riyadh');
  final _zipCtrl = TextEditingController(text: '12214');

  final _cardNameCtrl = TextEditingController();
  final _cardNumberCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController();

  static const List<Map<String, dynamic>> _paymentMethods = [
    {'icon': Icons.credit_card_rounded, 'label': 'CREDIT / DEBIT CARD'},
    {'icon': Icons.account_balance_wallet_rounded, 'label': 'APPLE PAY'},
    {'icon': Icons.paypal_rounded, 'label': 'PAYPAL'},
    {'icon': Icons.money_rounded, 'label': 'CASH ON DELIVERY'},
  ];

  @override
  void dispose() {
    _nameCtrl.dispose(); _phoneCtrl.dispose(); _addressCtrl.dispose();
    _cityCtrl.dispose(); _zipCtrl.dispose(); _cardNameCtrl.dispose();
    _cardNumberCtrl.dispose(); _expiryCtrl.dispose(); _cvvCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(title: 'CHECKOUT', showBackButton: true),
      body: Column(
        children: [
          _buildStepIndicator(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _currentStep == 0
                    ? _buildAddressStep()
                    : _currentStep == 1
                        ? _buildPaymentStep()
                        : _buildReviewStep(),
              ),
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildStepIndicator() {
    final steps = ['ADDRESS', 'PAYMENT', 'REVIEW'];
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      child: Row(
        children: List.generate(steps.length, (i) {
          final active = i == _currentStep;
          final done = i < _currentStep;
          return Expanded(
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 3,
                  color: done || active ? AppColors.primary : AppColors.surfaceContainerHigh,
                ),
                const SizedBox(height: 12),
                Text(
                  steps[i],
                  style: AppTextStyles.labelCaps.copyWith(
                    fontSize: 9,
                    color: active ? AppColors.primary : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildAddressStep() {
    return Column(
      key: const ValueKey('address'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('DELIVERY DETAILS', style: AppTextStyles.h2),
        const SizedBox(height: 32),
        _field(_nameCtrl, 'FULL NAME'),
        const SizedBox(height: 24),
        _field(_phoneCtrl, 'PHONE NUMBER', keyboard: TextInputType.phone),
        const SizedBox(height: 24),
        _field(_addressCtrl, 'STREET ADDRESS'),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(child: _field(_cityCtrl, 'CITY')),
            const SizedBox(width: 24),
            Expanded(child: _field(_zipCtrl, 'ZIP CODE', keyboard: TextInputType.number)),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentStep() {
    return Column(
      key: const ValueKey('payment'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('PAYMENT METHOD', style: AppTextStyles.h2),
        const SizedBox(height: 32),
        ..._paymentMethods.asMap().entries.map((e) => _PaymentOptionTile(
              label: e.value['label'] as String,
              selected: _selectedPayment == e.key,
              onTap: () => setState(() => _selectedPayment = e.key),
            )),
        if (_selectedPayment == 0) ...[
          const SizedBox(height: 48),
          Text('CARD DETAILS', style: AppTextStyles.h3),
          const SizedBox(height: 32),
          _field(_cardNameCtrl, 'CARDHOLDER NAME'),
          const SizedBox(height: 24),
          _field(_cardNumberCtrl, 'CARD NUMBER', keyboard: TextInputType.number, hint: '0000 0000 0000 0000'),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _field(_expiryCtrl, 'MM/YY', keyboard: TextInputType.number, hint: '12/25')),
              const SizedBox(width: 24),
              Expanded(child: _field(_cvvCtrl, 'CVV', keyboard: TextInputType.number, obscure: true, hint: '***')),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildReviewStep() {
    return Consumer<CartProvider>(
      builder: (_, cart, __) => Column(
        key: const ValueKey('review'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ORDER REVIEW', style: AppTextStyles.h2),
          const SizedBox(height: 32),
          _ReviewSection(
            title: 'DELIVERY ADDRESS',
            content: '${_nameCtrl.text}\n${_addressCtrl.text}\n${_cityCtrl.text}, ${_zipCtrl.text}',
          ),
          const SizedBox(height: 32),
          _ReviewSection(
            title: 'PAYMENT METHOD',
            content: _paymentMethods[_selectedPayment]['label'] as String,
          ),
          const SizedBox(height: 48),
          Text('ITEMS', style: AppTextStyles.labelCaps),
          const SizedBox(height: 16),
          ...cart.items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Expanded(child: Text(item.product.name.toUpperCase(), style: AppTextStyles.bodyMedium)),
                Text('\$${item.totalPrice.toStringAsFixed(0)}', style: AppTextStyles.priceSmall),
              ],
            ),
          )),
          const SizedBox(height: 48),
          _buildTotalSection(cart),
        ],
      ),
    );
  }

  Widget _buildTotalSection(CartProvider cart) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _summaryRow('SUBTOTAL', '\$${cart.subtotal.toStringAsFixed(0)}'),
          const SizedBox(height: 12),
          _summaryRow('SHIPPING', cart.shippingFee == 0 ? 'FREE' : '\$${cart.shippingFee.toStringAsFixed(0)}'),
          const SizedBox(height: 12),
          _summaryRow('TAX', '\$${cart.tax.toStringAsFixed(0)}'),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(color: AppColors.outlineVariant, height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOTAL', style: AppTextStyles.labelCaps),
              Text('\$${cart.total.toStringAsFixed(0)}', style: AppTextStyles.price),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.labelCaps.copyWith(fontSize: 9, color: AppColors.textSecondary)),
        Text(value, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildBottomBar() {
    final isLastStep = _currentStep == 2;
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      color: AppColors.background,
      child: Row(
        children: [
          if (_currentStep > 0) ...[
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _currentStep--),
                child: Container(
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.surfaceContainerHigh),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('BACK', style: AppTextStyles.labelCaps),
                ),
              ),
            ),
            const SizedBox(width: 16),
          ],
          Expanded(
            flex: 2,
            child: GoldButton(
              label: isLastStep ? 'PLACE ORDER' : 'CONTINUE',
              onPressed: isLastStep ? _placeOrder : () => setState(() => _currentStep++),
              isLoading: _isPlacingOrder,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _placeOrder() async {
    setState(() => _isPlacingOrder = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    context.read<CartProvider>().clearCart();
    setState(() => _isPlacingOrder = false);
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const _OrderSuccessScreen()));
  }

  Widget _field(TextEditingController ctrl, String label, {TextInputType keyboard = TextInputType.text, String? hint, bool obscure = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.labelCaps.copyWith(fontSize: 10, color: AppColors.textSecondary)),
        const SizedBox(height: 8),
        TextField(
          controller: ctrl,
          keyboardType: keyboard,
          obscureText: obscure,
          style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: hint,
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
            isDense: true,
            enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.surfaceContainerHigh)),
            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
          ),
        ),
      ],
    );
  }
}

class _PaymentOptionTile extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _PaymentOptionTile({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: selected ? AppColors.surfaceContainerHigh : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
          border: selected ? Border.all(color: AppColors.primary.withOpacity(0.3)) : null,
        ),
        child: Row(
          children: [
            Text(label, style: AppTextStyles.labelCaps.copyWith(color: selected ? AppColors.primary : AppColors.onSurface)),
            const Spacer(),
            if (selected) const Icon(Icons.check_circle_rounded, color: AppColors.primary, size: 20),
          ],
        ),
      ),
    );
  }
}

class _ReviewSection extends StatelessWidget {
  final String title;
  final String content;
  const _ReviewSection({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.labelCaps.copyWith(color: AppColors.textSecondary)),
        const SizedBox(height: 12),
        Text(content, style: AppTextStyles.bodyLarge.copyWith(height: 1.6)),
      ],
    );
  }
}

class _OrderSuccessScreen extends StatelessWidget {
  const _OrderSuccessScreen();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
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
                child: const Icon(Icons.check_rounded, color: AppColors.primary, size: 72),
              ),
              const SizedBox(height: 48),
              Text('ORDER PLACED', style: AppTextStyles.displayMedium),
              const SizedBox(height: 16),
              Text('YOUR SELECTION IS BEING PREPARED AT OUR ATELIER', 
                style: AppTextStyles.labelCaps.copyWith(color: AppColors.textSecondary), textAlign: TextAlign.center),
              const SizedBox(height: 64),
              GoldButton(
                label: 'CONTINUE SHOPPING',
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
