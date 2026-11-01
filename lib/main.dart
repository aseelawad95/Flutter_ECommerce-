import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:kashop/common/button/button_cubit.dart';
import 'package:kashop/core/helper_function/shared_prefs.dart';
import 'package:kashop/features/presentation/auth/pages/login_page.dart';
import 'package:kashop/service_locator.dart';
import 'package:kashop/splash_page.dart';

void main() async{
  Stripe.publishableKey = 'pk_test_xxxxxxxxxxxxxxxx';
    setupServiceLocator();
    WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefsHelper.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ButtonCubit>(create: (_) => ButtonCubit()),
              ],
        child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        // theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: SplashPage(),
      ),
    );
  }
}
