import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.email,
  });

  final String name;
  final String email;

  String get _initials {
    final words =
        name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();

    if (words.isEmpty) return '?';

    final letters = words.length == 1
        ? words.first.characters.take(2).toString()
        : words[0].characters.first + words[1].characters.first;

    return letters.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: context.r(44),
          backgroundColor: AppColors.textFieldColor,
          child: CustomText(
            text: _initials,
            fontSize: context.sp(28),
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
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
}