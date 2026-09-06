import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/button/button_cubit.dart';
import 'package:kashop/features/presentation/auth/bloc/add_to_cart/add_to_cart_cubit.dart';
import 'package:kashop/service_locator.dart';
import 'package:kashop/splash_page.dart';

void main() {
    setupServiceLocator();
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
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: MultiBlocProvider(
          providers: [BlocProvider<ButtonCubit>(create: (_) => ButtonCubit()),
          BlocProvider<AddToCartCubit>(create: (_) => sl<AddToCartCubit>()),
          ],
          child:  SplashPage(),
        ),
      ),
    );
  }
}
