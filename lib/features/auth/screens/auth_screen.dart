import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/enums.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/features/auth/widgets/login_form.dart';
import 'package:deliver/features/auth/widgets/signup_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthScreen extends StatefulWidget {
  static const String routeName = "auth_screen";
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.greyBackgroundCOlor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              final AuthBloc authBloc = context.read<AuthBloc>();
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.welcome,
                        style: boldStyle(context: context, fontColor: AppColors.black, fontSize: 24)),
                    const SizedBox(height: 8),
                    ListTile(
                      tileColor:
                          authBloc.authRadio == AuthRadio.signUp ? AppColors.white : AppColors.greyBackgroundCOlor,
                      title: Text(AppStrings.createYourAccount,
                          style: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 16)),
                      leading: Radio(
                        activeColor: AppColors.secondaryColor,
                        value: AuthRadio.signUp,
                        groupValue: authBloc.authRadio,
                        onChanged: (AuthRadio? val) {
                          authBloc.add(AuthRadioChangeEvent(authRadio: val ?? AuthRadio.signUp));
                        },
                      ),
                    ),
                    if (authBloc.authRadio == AuthRadio.signUp) const SignUpForm(),
                    ListTile(
                      tileColor:
                          authBloc.authRadio == AuthRadio.signIn ? AppColors.white : AppColors.greyBackgroundCOlor,
                      title: Text(AppStrings.signIn,
                          style: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 16)),
                      leading: Radio(
                        activeColor: AppColors.secondaryColor,
                        value: AuthRadio.signIn,
                        groupValue: authBloc.authRadio,
                        onChanged: (AuthRadio? val) {
                          authBloc.add(AuthRadioChangeEvent(authRadio: val ?? AuthRadio.signIn));
                        },
                      ),
                    ),
                    if (authBloc.authRadio == AuthRadio.signIn) const LoginForm(),
                    const SizedBox(height: 20),
                    Text(
                      AppStrings.testCredentials,
                      style: semiBold500Style(context: context),
                    ),
                    Text(
                      AppStrings.testEmail,
                      style: semiBold500Style(context: context),
                    ),
                    Text(
                      AppStrings.testPassword,
                      style: semiBold500Style(context: context),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
