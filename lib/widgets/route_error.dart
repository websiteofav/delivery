import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:flutter/material.dart';

class RouteError extends StatelessWidget {
  const RouteError({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Text(
        AppStrings.screenDoesNotExist,
        style: semiBold400Style(context: context, fontColor: AppColors.black, fontSize: 20),
      )),
    );
  }
}
