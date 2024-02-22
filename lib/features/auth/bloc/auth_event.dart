part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

class AuthRadioChangeEvent extends AuthEvent {
  final AuthRadio authRadio;
  AuthRadioChangeEvent({required this.authRadio});
}

class AuthSignUpEvent extends AuthEvent {
  final BuildContext context;

  AuthSignUpEvent(this.context);
}

class AuthSignInEvent extends AuthEvent {
  final BuildContext context;

  AuthSignInEvent(this.context);
}
class AuthGetUserDataEvent extends AuthEvent {
  final BuildContext context;

  AuthGetUserDataEvent(this.context);
}


class SetUserModelEvent extends AuthEvent {
  final UserModel? userModel;

  SetUserModelEvent(this.userModel);
}


