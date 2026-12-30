import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/button/button_cubit.dart';
import 'package:kashop/common/widgets/basic_app_button.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/common/widgets/custom_textfield.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/data/models/send_sode_model.dart';
import 'package:kashop/features/domain/usecases/auth/send_code.dart';
import 'package:kashop/features/presentation/auth/pages/otp_password_page.dart';
import 'package:kashop/service_locator.dart';

class SendCodeBody extends StatefulWidget {
  const SendCodeBody({super.key});

  @override
  State<SendCodeBody> createState() => _SendCodeBodyState();
}

class _SendCodeBodyState extends State<SendCodeBody> {
  final TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ButtonCubit(),
      child: BlocListener<ButtonCubit, ButtonState>(
        listener: (context, state) {
          if (state is ButtonSuccessState) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    OTPPasswordPage(email: emailController.text.trim()),
              ),
            );
          }
          if (state is ButtonFailureState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage)),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(height: context.h(60)),
              Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: AppColors.primaryColor,
                ),
                child: Image.asset(
                  "assets/home/splashHome.png",
                  color: Colors.white,
                  width: 30,
                  height: 25,
                  cacheWidth: 120,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: context.h(16)),
              CustomText(
                text: "Forgot Password",
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
              SizedBox(height: context.h(8)),
              CustomText(
                text: "Enter your email address to receive a reset code.",
                color: AppColors.textColor,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: context.h(25)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "EMAIL ADDRESS",
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                  CustomTextField(
                    isPassword: false,
                    controller: emailController,
                    icon: CupertinoIcons.mail,
                  ),
                ],
              ),
              SizedBox(height: context.h(25)),
              _forgotButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _forgotButton() {
    return Builder(
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: BasicAppButton(
            width: 340,
            height: 49,
            title: 'Send Reset Code',
            onPressed: () {
              context.read<ButtonCubit>().excute(
                    usecase: sl<SendCodeUseCase>(),
                    params: SendCodeModel(
                      email: emailController.text.trim(),
                    ),
                  );
            },
          ),
        );
      },
    );
  }
}