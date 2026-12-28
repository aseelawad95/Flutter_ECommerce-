import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.email,
    this.avatarUrl,
  });

  final String name;
  final String email;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            _avatar(context),
           
          ],
        ),
        SizedBox(height: context.sm),
        CustomText(
          text: name,
          fontSize: context.sp(18),
          fontWeight: FontWeight.w600,
          color: AppColors.primaryText,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.h(2)),
        CustomText(
          text: email,
          fontSize: context.sp(13),
          color: AppColors.textColor,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _avatar(BuildContext context) {
    final url = avatarUrl;
    final trimmed = name.trim();

    return CircleAvatar(
      radius: context.r(44),
      backgroundColor: AppColors.textFieldColor,
      backgroundImage: url == null ? null : NetworkImage(url),
      child: url != null
          ? null
          : CustomText(
              text: trimmed.isEmpty ? '?' : trimmed[0].toUpperCase(),
              fontSize: context.sp(30),
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
    );
  }
}