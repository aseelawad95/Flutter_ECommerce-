import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: context.w(52),
      child: OutlinedButton.icon(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: BorderSide(color: AppColors.dangerBackground),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.buttonRadius),
          ),
        ),
        icon: Icon(
          Icons.logout,
          color: AppColors.dangerColor,
          size: context.r(18),
        ),
        label: CustomText(
          text: 'Logout',
          fontSize: context.sp(14),
          fontWeight: FontWeight.w600,
          color: AppColors.dangerColor,
        ),
      ),
    );
  }
}