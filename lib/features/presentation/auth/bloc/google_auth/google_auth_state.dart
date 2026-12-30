part of 'google_auth_cubit.dart';

abstract class GoogleAuthState {}

class GoogleAuthInitial extends GoogleAuthState {}

class GoogleAuthLoading extends GoogleAuthState {}

class GoogleAuthSuccess extends GoogleAuthState {
  GoogleAuthSuccess(this.accessToken);
  final String accessToken;
}

class GoogleAuthFailure extends GoogleAuthState {
  GoogleAuthFailure(this.message);
  final String message;
}


