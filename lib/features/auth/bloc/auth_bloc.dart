import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/enums.dart';
import 'package:deliver/features/auth/models/user_model.dart';
import 'package:deliver/features/auth/repository/auth_repository.dart';
import 'package:deliver/features/home/screens/home_screen.dart';
import 'package:deliver/utils/api_base_stream_response.dart';
import 'package:deliver/utils/user_preferences.dart';
import 'package:deliver/utils/utils.dart';
import 'package:deliver/widgets/bottom_bar.dart';
import 'package:flutter/material.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthRepository authRepository;
  UserModel? userModel;

  AuthRadio authRadio = AuthRadio.signUp;
  final signUpFormKey = GlobalKey<FormState>();
  final signInFormKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  AuthBloc(this.authRepository) : super(AuthInitial()) {
    on<AuthEvent>((event, emit) {});
    on<AuthRadioChangeEvent>((event, emit) {
      authRadio = event.authRadio;
      emit(AuthLoaded());
    });
    on<AuthSignUpEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await authRepository.signUp(
            context: context,
            email: emailController.text,
            password: passwordController.text,
            name: nameController.text);
        if (result.data != null) {
          if (context.mounted) {
            Utils.showSnackBar(context, AppStrings.signUpSuccessFull, backgroundColor: AppColors.success);
          }
          emailController.clear();
          passwordController.clear();
          nameController.clear();
          authRadio = AuthRadio.signIn;
          emit(AuthLoaded());
        } else {
          emit(AuthError());
        }
      } catch (e) {
        emit(AuthError());
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignUpEvent, $e");
      }
    });
    on<AuthSignInEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await authRepository.signIn(
            context: context, email: emailController.text, password: passwordController.text);
        if (result.data != null) {
          if (context.mounted) {
            final model = UserModel.fromJson(result.data);
            emailController.clear();
            passwordController.clear();
            userModel = model;

            UserPreferences.setUserToken(model.token);

            Navigator.pushNamedAndRemoveUntil(context, BottomBar.routeName, (route) => false);
          }

          emit(AuthLoaded());
        } else {
          emit(AuthError());
        }
      } catch (e) {
        emit(AuthError());
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignInEvent, $e");
      }
    });

    on<AuthGetUserDataEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await authRepository.getUserData(context);
        if (result.data != null) {
          if (context.mounted) {
            final model = UserModel.fromJson(result.data);

            userModel = model;
          }

          emit(AuthLoaded());
        } else {
          emit(AuthError());
        }
      } catch (e) {
        emit(AuthError());
        if (context.mounted) {
          //     Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignUpEvent, $e");
      }
    });
    on<SetUserModelEvent>((event, emit) {
      userModel = event.userModel;
      emit(AuthLoaded());
    });
  }
}
