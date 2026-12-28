import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/basic_app_button.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/message_extension.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/profile/bloc/editUser/edit_user_cubit.dart';
import 'package:kashop/features/presentation/profile/widgets/app_text_field.dart';
import 'package:kashop/features/presentation/profile/widgets/surface_card.dart';

class EditProfileCard extends StatelessWidget {
  const EditProfileCard({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.onUpdate,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final VoidCallback onUpdate;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: BlocConsumer<EditUserCubit, EditUserState>(
        listener: (context, state) {
          if (state is EditUserLoaded) {
            nameController.text = state.user.userName;
            emailController.text = state.user.email;
            context.showMessage('Profile updated successfully.');
          }
          if (state is EditUserError) {
            context.showMessage(state.message);
          }
        },
        builder: (context, state) {
          if (state is EditUserLoading) {
            return SizedBox(
              height: context.h(200),
              child: const Center(child: CircularProgressIndicator()),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Edit Profile',
                fontSize: context.sp(17),
                fontWeight: FontWeight.w700,
                color: AppColors.primaryText,
              ),
              SizedBox(height: context.md),
              _label(context, 'Full Name'),
              SizedBox(height: context.xs),
              AppTextField(controller: nameController),
              SizedBox(height: context.md),
              _label(context, 'Email Address'),
              SizedBox(height: context.xs),
              AppTextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: context.lg),
              BasicAppButton(title: 'Update Profile', onPressed: onUpdate),
            ],
          );
        },
      ),
    );
  }

  Widget _label(BuildContext context, String text) {
    return CustomText(
      text: text,
      fontSize: context.sp(12),
      fontWeight: FontWeight.w600,
      color: AppColors.primaryColor,
    );
  }
}