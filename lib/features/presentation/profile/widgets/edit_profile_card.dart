import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/basic_app_button.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/presentation/profile/bloc/editUser/edit_user_cubit.dart';
import 'package:kashop/features/presentation/profile/pages/profile_page.dart';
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
          print('EditUserCubit state: $state');
          if (state is EditUserLoaded) {
            nameController.text = state.user.userName;
            emailController.text = state.user.email;
          }
        },
        builder: (context, state) {
          if (state is EditUserLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is EditUserError) {
            print('Error updating user: ${state.message}');
            return SizedBox(
              height: 200,
              child: Center(
                child: CustomText(text: state.message, color: Colors.red),
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Edit Profile',
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryText,
              ),
              const SizedBox(height: Spacing.md),
              CustomText(
                text: 'Full Name',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
              const SizedBox(height: Spacing.xs),
              AppTextField(controller: nameController),
              const SizedBox(height: Spacing.md),
              CustomText(
                text: 'Email Address',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
              const SizedBox(height: Spacing.xs),
              AppTextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: Spacing.lg),
              Builder(
                builder: (context) {
                  return BasicAppButton(
                    title: 'Update Profile',
                    onPressed: onUpdate,
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}