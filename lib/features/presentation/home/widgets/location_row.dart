import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';

class LocationRow extends StatelessWidget {
  const LocationRow({super.key, 
    required this.address,
    required this.isLoading,
    required this.onTap,
  });

  final String? address;
  final bool isLoading;
  final VoidCallback onTap;

  String get _label {
    if (isLoading) return 'Getting your location...';
    return address ?? 'Tap to set your location';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            CupertinoIcons.location_solid,
            size: context.r(14),
            color: AppColors.primaryColor,
          ),
          SizedBox(width: context.xs),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: context.screenWidth * 0.6),
            child: CustomText(
              text: _label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              color: AppColors.textColor,
              fontSize: context.sp(12),
            ),
          ),
        ],
      ),
    );
  }
}