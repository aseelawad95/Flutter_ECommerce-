import 'package:flutter/material.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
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
      style: TextStyle(
        fontSize: context.sp(14),
        color: AppColors.primaryText,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.textFieldColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: context.md,
          vertical: context.h(14),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.fieldRadius),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}