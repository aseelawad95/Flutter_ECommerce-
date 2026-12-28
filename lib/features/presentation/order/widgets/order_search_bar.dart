import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';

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
        Expanded(child: _searchBox(context)),
        SizedBox(width: context.w(10)),
        _filterButton(context),
      ],
    );
  }

  Widget _searchBox(BuildContext context) {
    final textStyle = TextStyle(
      color: AppColors.textColor,
      fontSize: context.sp(13),
    );

    return Container(
      height: context.w(46),
      padding: EdgeInsets.symmetric(horizontal: context.w(12)),
      decoration: BoxDecoration(
        color: AppColors.textFieldColor,
        borderRadius: BorderRadius.circular(context.r(12)),
      ),
      child: Row(
        children: [
          Icon(
            CupertinoIcons.search,
            size: context.r(18),
            color: AppColors.textColor,
          ),
          SizedBox(width: context.sm),
          Expanded(
            child: TextField(
              controller: controller,
              style: textStyle,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: "Search orders...",
                hintStyle: textStyle,
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
          SizedBox(width: context.sm),
          _timeChip(context),
        ],
      ),
    );
  }

  Widget _timeChip(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.w(10),
        vertical: context.h(8),
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(context.r(20)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomText(
            text: "All Time",
            color: Colors.white,
            fontSize: context.sp(12),
          ),
          SizedBox(width: context.xs),
          Icon(
            CupertinoIcons.chevron_down,
            size: context.r(12),
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _filterButton(BuildContext context) {
    return GestureDetector(
      onTap: onFilterTap,
      child: Container(
        height: context.w(46),
        width: context.w(46),
        decoration: BoxDecoration(
          color: AppColors.textFieldColor,
          borderRadius: BorderRadius.circular(context.r(12)),
        ),
        child: Icon(
          CupertinoIcons.slider_horizontal_3,
          size: context.r(18),
          color: AppColors.primaryColor,
        ),
      ),
    );
  }
}