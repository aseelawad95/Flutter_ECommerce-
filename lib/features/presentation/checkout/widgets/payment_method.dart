import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/domain/entities/payment_method.dart';

extension PaymentMethodUi on PaymentMethod {
  String get label => switch (this) {
        PaymentMethod.cash => 'Cash',
        PaymentMethod.visa => 'Visa',
      };

  IconData get icon => switch (this) {
        PaymentMethod.cash => CupertinoIcons.money_dollar_circle,
        PaymentMethod.visa => CupertinoIcons.creditcard,
      };
}

class PaymentMethodSelector extends StatelessWidget {
  const PaymentMethodSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final PaymentMethod selected;
  final ValueChanged<PaymentMethod> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: "Payment method",
          color: AppColors.textColor,
          fontWeight: FontWeight.bold,
          fontSize: context.sp(14),
        ),
        SizedBox(height: context.h(12)),
        Row(
          children: [
            for (final method in PaymentMethod.values)
              Expanded(
                child: _PaymentOption(
                  method: method,
                  isSelected: method == selected,
                  onTap: () => onChanged(method),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _PaymentOption extends StatelessWidget {
  const _PaymentOption({
    required this.method,
    required this.isSelected,
    required this.onTap,
  });

  final PaymentMethod method;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primaryColor : AppColors.textColor;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.symmetric(horizontal: context.xs),
        padding: EdgeInsets.symmetric(vertical: context.h(14)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(context.fieldRadius),
          color: isSelected
              ? AppColors.primaryColor.withValues(alpha: 0.08)
              : Colors.white,
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : Colors.grey.shade300,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(method.icon, color: color, size: context.r(24)),
            SizedBox(width: context.sm),
            CustomText(
              text: method.label,
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: context.sp(14),
            ),
          ],
        ),
      ),
    );
  }
}