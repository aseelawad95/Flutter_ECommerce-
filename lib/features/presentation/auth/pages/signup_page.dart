import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/button/button_cubit.dart';
import 'package:kashop/common/widgets/basic_app_button.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/common/widgets/custom_textfield.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/data/models/signup_req_params.dart';
import 'package:kashop/features/domain/usecases/auth/signup.dart';
import 'package:kashop/features/presentation/auth/pages/login_page.dart';
import 'package:kashop/service_locator.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    userNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _goToLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocProvider(
          create: (_) => ButtonCubit(),
          child: BlocListener<ButtonCubit, ButtonState>(
            listener: (context, state) {
              if (state is ButtonSuccessState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Account created, please login"),
                  ),
                );
                _goToLogin(context);
              }
              if (state is ButtonFailureState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.errorMessage)),
                );
              }
            },
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(20),
                  vertical: context.h(16),
                ),
                child: _signUpCard(context),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _signUpCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.w(20)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(context.cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            offset: Offset(0, context.h(5)),
            blurRadius: context.r(8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(context),
          SizedBox(height: context.h(36)),
          _label(context, "User Name"),
          SizedBox(height: context.xs),
          CustomTextField(
            icon: CupertinoIcons.person,
            controller: userNameController,
            isPassword: false,
          ),
          SizedBox(height: context.md),
          _label(context, "Email Address"),
          SizedBox(height: context.xs),
          CustomTextField(
            icon: CupertinoIcons.mail,
            controller: emailController,
            isPassword: false,
          ),
          SizedBox(height: context.md),
          _label(context, "Password"),
          SizedBox(height: context.xs),
          CustomTextField(
            icon: CupertinoIcons.lock,
            controller: passwordController,
            isPassword: true,
          ),
          SizedBox(height: context.xl),
          _signUpButton(),
          SizedBox(height: context.xl),
          _loginRow(context),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Transform.rotate(
            angle: 0.1,
            child: Container(
              width: context.w(64),
              height: context.w(64),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(context.r(16)),
                color: AppColors.primaryColor,
              ),
              child: Icon(
                CupertinoIcons.bag_fill,
                color: Colors.white,
                size: context.r(32),
              ),
            ),
          ),
          SizedBox(height: context.sm),
          CustomText(
            text: "ShopEase",
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: context.sp(20),
          ),
          SizedBox(height: context.xs),
          CustomText(
            text:
                "Find your favorites and enjoy a\nseamless shopping experience.",
            color: AppColors.textColor,
            fontSize: context.sp(14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _label(BuildContext context, String text) {
    return CustomText(
      text: text,
      color: AppColors.textColor,
      fontSize: context.sp(14),
      fontWeight: FontWeight.w500,
    );
  }

  Widget _signUpButton() {
    return Builder(
      builder: (context) {
        return BasicAppButton(
          title: 'Sign Up',
          onPressed: () {
            context.read<ButtonCubit>().excute(
                  usecase: sl<SignUpUseCase>(),
                  params: SignupReqParams(
                    email: emailController.text.trim(),
                    password: passwordController.text,
                    fullName: "test",
                    phoneNumber: "0798799439",
                    street: "amman",
                    username: userNameController.text.trim(),
                  ),
                );
          },
        );
      },
    );
  }

  Widget _loginRow(BuildContext context) {
    return Center(
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          CustomText(
            text: "Already have an account? ",
            fontSize: context.sp(14),
          ),
          CustomText(
            text: "Login",
            color: AppColors.primaryColor,
            fontSize: context.sp(16),
            fontWeight: FontWeight.bold,
            onTap: () => _goToLogin(context),
          ),
        ],
      ),
    );
  }
}