// lib/features/orders/presentation/widgets/orders_search_bar.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';

class OrdersSearchBar extends StatelessWidget {
  const OrdersSearchBar({
    super.key,
    required this.controller,
    this.onFilterTap,
  });

  final TextEditingController controller;
  final VoidCallback? onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.textFieldColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(CupertinoIcons.search, size: 18, color: AppColors.textColor),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: controller,
                    style: TextStyle(color: AppColors.textColor, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: "Search orders...",
                      hintStyle: TextStyle(color: AppColors.textColor, fontSize: 13),
                      border: InputBorder.none,
                      isCollapsed: true,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CustomText(
                        text: "All Time",
                        color: Colors.white,
                        fontSize: 12,
                      ),
                      const SizedBox(width: 4),
                      const Icon(CupertinoIcons.chevron_down,
                          size: 12, color: Colors.white),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: onFilterTap,
          child: Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: AppColors.textFieldColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(CupertinoIcons.slider_horizontal_3,
                size: 18, color: AppColors.primaryColor),
          ),
        ),
      ],
    );
  }
}