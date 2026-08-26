import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/button/button_cubit.dart';
import 'package:kashop/presentation/auth/pages/login_page.dart';
import 'package:kashop/presentation/cart/pages/cart_page.dart';
import 'package:kashop/presentation/home/pages/home_page.dart';
import 'package:kashop/presentation/home/pages/root.dart';
import 'package:kashop/service_locator.dart';

void main() {
    setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: MultiBlocProvider(
        providers: [BlocProvider<ButtonCubit>(create: (_) => ButtonCubit())],
        child:  Root(),
      ),
    );
  }
}
