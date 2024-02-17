import 'dart:developer';

import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/utils/utils.dart';
import 'package:deliver/widgets/custom_button.dart';
import 'package:deliver/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthBloc authBloc = context.read<AuthBloc>();
    return Container(
      color: AppColors.backgroundColor,
      padding: const EdgeInsets.all(16),
      child: Form(
        key: authBloc.signUpFormKey,
        child: Column(children: [
          CustomTextField(
            controller: authBloc.nameController,
            hintText: AppStrings.name,
            validator: (value) {
              if ((value?.isEmpty ?? true)) {
                return AppStrings.nameIsRequired;
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomTextField(
            controller: authBloc.emailController,
            hintText: AppStrings.emailAddress,
            validator: (value) {
              if (!Utils.isValidEmail(value)) {
                return AppStrings.emailIsRequired;
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomTextField(
            controller: authBloc.passwordController,
            hintText: AppStrings.password,
            validator: (value) {
              if ((value?.length ?? 0) < 6) {
                return AppStrings.password6Characters;
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomButton(
            text: AppStrings.signUp,
            textStyle: semiBold500Style(context: context, fontColor: AppColors.white, fontSize: 16),
            onPressed: () {
              if (authBloc.signUpFormKey.currentState?.validate() ?? false) {
                //   log('Success');
                authBloc.add(AuthSignUpEvent(context));
              }
            },
            borderRadius: BorderRadius.circular(8),
            color: AppColors.secondaryColor,
          )
        ]),
      ),
    );
  }
}
