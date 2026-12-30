import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:kashop/common/button/button_cubit.dart';
import 'package:kashop/core/helper_function/shared_prefs.dart';
import 'package:kashop/core/navigation/app_navigator.dart';
import 'package:kashop/core/network/auth_interceptor.dart';
import 'package:kashop/core/network/cookie_setup.dart';
import 'package:kashop/features/data/source/local_notification_service.dart';
import 'package:kashop/features/domain/usecases/notification/get_notification_usecase.dart';
import 'package:kashop/features/presentation/auth/pages/login_page.dart';
import 'package:kashop/features/presentation/notification/bloc/get_notification_cubit.dart';
import 'package:kashop/firebase_options.dart';
import 'package:kashop/service_locator.dart';
import 'package:kashop/splash_page.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');
  await initCookieJar();
  setupServiceLocator();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await LocalNotificationService.instance.init();
  await SharedPrefsHelper.instance.init();

  AuthInterceptor.onSessionExpired = () {
    navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => LoginPage()),
      (route) => false,
    );
  };

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ButtonCubit>(create: (_) => ButtonCubit()),
        BlocProvider<NotificationsCubit>(
          create: (_) => NotificationsCubit(sl<GetNotificationsUseCase>()),
        ),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        home: SplashPage(),
      ),
    );
  }
}