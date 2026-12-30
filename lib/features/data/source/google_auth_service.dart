import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kashop/core/constants/api_urls.dart'; 
import 'package:kashop/core/helper_function/shared_prefs.dart';
import 'package:kashop/core/network/dio_client.dart';

class GoogleAuthService {
  GoogleAuthService(this._dioClient);

  static const _serverClientId =
      '183454279490-es0co1d0c508otlgang389ltqjssrncf.apps.googleusercontent.com';

  final DioClient _dioClient;
  static Future<void>? _init;

  Future<String> signIn() async {
    await (_init ??= GoogleSignIn.instance.initialize(
      serverClientId: _serverClientId,
    ));

    final account = await GoogleSignIn.instance.authenticate();
    final credential = GoogleAuthProvider.credential(
      idToken: account.authentication.idToken,
    );
    final userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);
    final firebaseToken = await userCredential.user!.getIdToken();

    final response = await _dioClient.post(
      ApiUrls.googleLogin,
      data: {'idToken': firebaseToken},
    );

    final token = response.data['accessToken'] as String;
    await SharedPrefsHelper.instance.setString('token', token);

    return token;
  }
}