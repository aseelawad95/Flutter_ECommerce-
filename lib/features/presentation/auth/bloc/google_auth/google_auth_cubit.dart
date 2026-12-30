import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kashop/features/data/source/google_auth_service.dart';

part 'google_auth_state.dart';

class GoogleAuthCubit extends Cubit<GoogleAuthState> {
  GoogleAuthCubit(this._service) : super(GoogleAuthInitial());

  final GoogleAuthService _service;

  Future<void> signIn() async {
    emit(GoogleAuthLoading());
    try {
      emit(GoogleAuthSuccess(await _service.signIn()));
    } on GoogleSignInException catch (e) {
      debugPrint('Google: ${e.code} ${e.description}');
      emit(e.code == GoogleSignInExceptionCode.canceled
          ? GoogleAuthInitial()
          : GoogleAuthFailure('Google sign-in failed'));
    } on DioException catch (e) {
      debugPrint('Server: ${e.response?.statusCode} ${e.response?.data}');
      debugPrint('URL: ${e.requestOptions.uri} | ${e.message}');
      emit(GoogleAuthFailure('Server error, please try again'));
    } catch (e) {
      debugPrint('Login: $e');
      emit(GoogleAuthFailure('Something went wrong, please try again'));
    }
  }
}