import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/core/helper_function/message_extension.dart';
import 'package:kashop/features/presentation/auth/bloc/google_auth/google_auth_cubit.dart';


class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key, required this.onSuccess});

  final ValueChanged<String> onSuccess;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GoogleAuthCubit, GoogleAuthState>(
      listener: (context, state) {
        if (state is GoogleAuthSuccess) onSuccess(state.accessToken);
        if (state is GoogleAuthFailure) context.showMessage(state.message);
      },
      builder: (context, state) {
        final loading = state is GoogleAuthLoading;
        return OutlinedButton(
          onPressed:
              loading ? null : () => context.read<GoogleAuthCubit>().signIn(),
          child: loading
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Continue with Google'),
        );
      },
    );
  }
}