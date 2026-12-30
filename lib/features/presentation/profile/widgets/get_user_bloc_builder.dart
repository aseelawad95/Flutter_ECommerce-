import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/profile/bloc/get_userby_id/get_userby_id_cubit.dart';
import 'package:kashop/features/presentation/profile/widgets/profile_header.dart';

class GetUserBlocBuilderBody extends StatelessWidget {
  const GetUserBlocBuilderBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetUserbyIdCubit, GetUserbyIdState>(
      builder: (context, state) {
        if (state is GetUserByIdLoading) {
          return _placeholder(context, const CircularProgressIndicator());
        }

        if (state is GetUserByIdError) {
          return _placeholder(
            context,
            CustomText(
              text: state.message,
              color: Colors.red,
              fontSize: context.sp(14),
              textAlign: TextAlign.center,
            ),
          );
        }

        if (state is! GetUserByIdLoaded) return const SizedBox.shrink();

        return ProfileHeader(
          name: state.user.userName,
          email: state.user.email,
          // avatarUrl: 'https://i.pravatar.cc/150?img=47',
        );
      },
    );
  }

  Widget _placeholder(BuildContext context, Widget child) {
    return SizedBox(
      height: context.h(200),
      child: Center(child: child),
    );
  }
}