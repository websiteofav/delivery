import 'dart:developer';
import 'dart:io';

import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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

    return emailRegex.hasMatch(email ?? '');
  }

  static Future<List<File>> pickImages() async {
    List<File> images = [];
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: true,
      );
      if (result != null && result.files.isNotEmpty) {
        for (int i = 0; i < result.files.length; i++) {
          images.add(File(result.files[i].path ?? ''));
        }
      }
    } catch (e) {
      log("pickImages ${e.toString()}");
    }

    return images;
  }

  static bool isNumeric(String? str) {
    if (str == null) {
      return false;
    }
    return double.tryParse(str) != null;
  }

  static String convertFromMilliSecondSinceEpoch(int date) {
    String formattedDate = '';
    final date2 = DateTime.fromMillisecondsSinceEpoch(date);
    formattedDate = DateFormat().format(date2);
    return formattedDate;
  }
}
