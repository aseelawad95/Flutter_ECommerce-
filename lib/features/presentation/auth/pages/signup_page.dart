import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/button/button_cubit.dart';
import 'package:kashop/common/widgets/basic_app_button.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/common/widgets/custom_textfield.dart';
import 'package:kashop/core/constants/app_colors.dart';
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
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
    final TextEditingController userNameController = TextEditingController();


@override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    userNameController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        toolbarHeight: 0,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: BlocProvider(
          create: (context) => ButtonCubit(),
          child: BlocListener<ButtonCubit, ButtonState>(
            listener: (context, state) {
              if (state is ButtonSuccessState) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const SignUpPage()),
                );
              }
              if (state is ButtonFailureState) {
                var snackBar = SnackBar(content: Text(state.errorMessage));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            },
            child: Center(
              child: Container(
                // height: 600,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                     BoxShadow(
                      color: Colors.black26,
                      offset: const Offset(0, 5),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Transform.rotate(
                               angle:
                                      0.1, 
                              child: Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: AppColors.primaryColor,
                                ),
                                child: Icon(
                                  CupertinoIcons.bag_fill,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                            ),
                          SizedBox(height: size.height * 0.01),
                              
                            CustomText(
                              text: "ShopEase",
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                            CustomText(
                              color: AppColors.textColor,
                              text:
                                  "Find your favorites and enjoy a \n seamless shopping experience.",
                            ),
                          ],
                        ),
                      ),
                       SizedBox(height: size.height * 0.04),
                      CustomText(
                        text: "User Name",
                        color: AppColors.textColor,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: size.height * 0.001),
                      CustomTextField(
                        icon: CupertinoIcons.person,
                        controller: userNameController,
                        isPassword: false,
                      ),
                      SizedBox(height: size.height * 0.02),
                      CustomText(
                        text: "Email Address",
                        color: AppColors.textColor,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: size.height * 0.001),
                      CustomTextField(
                        icon: CupertinoIcons.mail,
                        controller: emailController,
                        isPassword: false,
                      ),
                      SizedBox(height: size.height * 0.02),
                      CustomText(
                        text: "Password",
                        color: AppColors.textColor,
                        fontWeight: FontWeight.w500,
                      ),
                     
                      SizedBox(height: size.height * 0.001),
                      CustomTextField(
                        icon: CupertinoIcons.lock,
                        controller: passwordController,
                        isPassword: true,
                      ),
                      SizedBox(height: size.height * 0.04),
                      _createAccountButton(context),
                      SizedBox(height: size.height * 0.04),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(text: "Already have an account? "),
                          CustomText(
                            onTap: () => Navigator.pushReplacement(context ,MaterialPageRoute(builder: 
                            (_) => LoginPage())),
                            text: "Login",
                            color: AppColors.primaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _createAccountButton(BuildContext context) {
    return Builder(
      builder: (context) {
        return BasicAppButton(
          title: 'Sign Up',
          onPressed: () {
            context.read<ButtonCubit>().excute(
              usecase: sl<SignUpUseCase>(),
              params: SignupReqParams(
                email: emailController.text,
                password: passwordController.text,
                fullName: "test",
                phoneNumber: "0798799439",
                street: "amman",
                username: userNameController.text
              ),
            );
          },
        );
      },
    );
  }
}
