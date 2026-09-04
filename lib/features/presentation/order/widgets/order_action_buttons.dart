import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/domain/entities/order_status.dart';


class OrderActionButtons extends StatelessWidget {
  const OrderActionButtons({
    super.key,
    required this.status,
    this.onPrimaryTap,
    this.onSecondaryTap,
  });

  final OrderStatus status;
  final VoidCallback? onPrimaryTap;
  final VoidCallback? onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case OrderStatus.delivered:
        return Row(
          children: [
            Expanded(
              child: _OutlinedActionButton(
                label: "Order Details",
                onTap: onSecondaryTap,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _FilledActionButton(
                label: "Reorder",
                onTap: onPrimaryTap,
              ),
            ),
          ],
        );

      case OrderStatus.shipped:
        return _TrackActionButton(onTap: onPrimaryTap);

      case OrderStatus.pending:
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: onSecondaryTap,
              child: CustomText(
                text: "Cancel Order",
                color: AppColors.secondaryText,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
            _OutlinedActionButton(
              label: "Contact Support",
              onTap: onPrimaryTap,
            ),
          ],
        );

      case OrderStatus.cancelled:
        return _OutlinedActionButton(
          label: "Order Details",
          onTap: onSecondaryTap,
        );
    }
  }
}

class _FilledActionButton extends StatelessWidget {
  const _FilledActionButton({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: CustomText(
          text: label,
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}

class _OutlinedActionButton extends StatelessWidget {
  const _OutlinedActionButton({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.textFieldColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: CustomText(
          text: label,
          color: AppColors.primaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}

class _TrackActionButton extends StatelessWidget {
  const _TrackActionButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 42,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(CupertinoIcons.location_solid,
            size: 16, color: AppColors.primaryColor),
        label: CustomText(
          text: "Track Order",
          color: AppColors.primaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.thirdColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}