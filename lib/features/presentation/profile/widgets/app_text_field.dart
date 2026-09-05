import 'package:flutter/material.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/presentation/profile/pages/profile_page.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({super.key, 
    required this.controller,
    this.keyboardType,
  });

  final TextEditingController controller;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(fontSize: 14, color: AppColors.primaryText),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.textFieldColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: Spacing.md,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(RadiusOption.field),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}