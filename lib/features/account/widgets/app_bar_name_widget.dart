import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppBarNameWidget extends StatelessWidget {
  const AppBarNameWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    final userModel = authBloc.userModel;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(left: 12),
      decoration: BoxDecoration(gradient: AppColors.appBarGradient),
      //padding: EdgeInsets.,
      child: RichText(
        text: TextSpan(
            text: AppStrings.hello,
            style: semiBold400Style(context: context, fontColor: AppColors.black, fontSize: 22),
            children: [
              TextSpan(
                text: " ${userModel?.name ?? ''}",
                style: semiBold600Style(context: context, fontColor: AppColors.black, fontSize: 22),
              ),
            ]),
      ),
    );
  }
}
