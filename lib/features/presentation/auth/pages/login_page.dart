import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/button/button_cubit.dart';
import 'package:kashop/common/widgets/basic_app_button.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/common/widgets/custom_textfield.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/message_extension.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/data/models/login_req_params.dart';
import 'package:kashop/features/data/source/google_auth_service.dart';
import 'package:kashop/features/domain/usecases/auth/login.dart';
import 'package:kashop/features/presentation/auth/bloc/google_auth/google_auth_cubit.dart';
import 'package:kashop/features/presentation/auth/pages/send_code_page.dart';
import 'package:kashop/features/presentation/auth/pages/signup_page.dart';
import 'package:kashop/features/presentation/auth/widgets/google_button.dart';
import 'package:kashop/features/presentation/home/pages/root.dart';
import 'package:kashop/service_locator.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _goHome(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Root()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => ButtonCubit()),
            BlocProvider(create: (_) => GoogleAuthCubit(sl<GoogleAuthService>())),
          ],
          child: BlocListener<ButtonCubit, ButtonState>(
            listener: (context, state) {
              if (state is ButtonSuccessState) _goHome(context);
              if (state is ButtonFailureState) {
                context.showMessage(state.errorMessage);
              }
            },
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(20),
                  vertical: context.h(16),
                ),
                child: _loginCard(context),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginCard(BuildContext context) {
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
          _label(context, "Email Address"),
          SizedBox(height: context.xs),
          CustomTextField(
            icon: CupertinoIcons.mail,
            controller: emailController,
            isPassword: false,
          ),
          SizedBox(height: context.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _label(context, "Password"),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SendCodePage()),
                  );
                },
                child: CustomText(
                  text: "Forgot Password?",
                  color: AppColors.primaryColor,
                  fontSize: context.sp(14),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: context.xs),
          CustomTextField(
            icon: CupertinoIcons.lock,
            controller: passwordController,
            isPassword: true,
          ),
          SizedBox(height: context.xl),
          _loginButton(),
          SizedBox(height: context.lg),
          Builder(
            builder: (context) => SizedBox(
              width: double.infinity,
              height: context.h(50),
              child: GoogleButton(onSuccess: (_) => _goHome(context)),
            ),
          ),
          SizedBox(height: context.xl),
          _signUpRow(context),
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

  Widget _loginButton() {
    return Builder(
      builder: (context) {
        return BasicAppButton(
          title: 'Login',
          onPressed: () {
            context.read<ButtonCubit>().excute(
              usecase: sl<LoginUseCase>(),
              params: LoginReqParams(
                email: emailController.text.trim(),
                password: passwordController.text,
              ),
            );
          },
        );
      },
    );
  }

  Widget _signUpRow(BuildContext context) {
    return Center(
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          CustomText(text: "Don't have an account? ", fontSize: context.sp(14)),
          CustomText(
            text: "Sign Up",
            color: AppColors.primaryColor,
            fontSize: context.sp(16),
            fontWeight: FontWeight.bold,
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const SignUpPage()),
            ),
          ),
        ],
      ),
    );
  }
}