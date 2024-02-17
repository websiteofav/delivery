import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:flutter/material.dart';

class Utils {
  static void showSnackBar(BuildContext context, String text, {Color backgroundColor = AppColors.red}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
        text,
        style: semiBold500Style(context: context, fontColor: AppColors.white),
      ),
      backgroundColor: backgroundColor,
    ));
  }

  static bool isValidEmail(String? email) {
    // Regular expression for a basic email validation
    if (email?.isEmpty ?? true) {
      return false;
    }
    RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$',
    );

    return emailRegex.hasMatch(email?? '');
  }
}
