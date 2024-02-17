part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

class AuthLoaded extends AuthState {
  AuthLoaded();
}


class AuthError extends AuthState {
  AuthError();
}
