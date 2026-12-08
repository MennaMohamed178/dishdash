import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../cubit/cart_state.dart';

class CartSummaryCard extends StatelessWidget {
  final CartLoaded state;

  const CartSummaryCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadii.cardBorderRadius,
        border: Border.all(color: AppColors.border, width: 0.8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Breakdown',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _SummaryRow(
            label: 'Subtotal (${state.totalItemCount} items)',
            value: CurrencyFormatter.format(state.subtotal),
          ),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'Fast Delivery Fee',
            value: CurrencyFormatter.format(state.deliveryFee),
            isGreen: true,
          ),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'Estimated Taxes (8%)',
            value: CurrencyFormatter.format(state.tax),
          ),
          const Divider(height: 24, thickness: 1, color: AppColors.border),
          _SummaryRow(
            label: 'Grand Total',
            value: CurrencyFormatter.format(state.grandTotal),
            isBold: true,
            fontSize: 18,
            primaryColor: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final bool isGreen;
  final bool primaryColor;
  final double fontSize;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.isGreen = false,
    this.primaryColor = false,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: isBold ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.bold,
            color: primaryColor
                ? AppColors.primary
                : (isGreen ? AppColors.success : AppColors.textPrimary),
          ),
        ),
      ],
    );
  }
}
