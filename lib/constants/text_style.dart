import "package:deliver/constants/app_colors.dart";
import "package:flutter/material.dart";

TextStyle boldStyle({
  @required BuildContext? context,
  double fontSize = 32.0,
  Color? fontColor,
  bool underLine = false,
  bool lineThrough = false,
}) {
  return TextStyle(
    decoration: (underLine
        ? TextDecoration.underline
        : lineThrough
            ? TextDecoration.lineThrough
            : null),
    // fontFamily: 'HKGrotesk',
    fontWeight: FontWeight.w700,
    fontStyle: FontStyle.normal,
    fontSize: fontSize,
    color: fontColor ?? AppColors.secondaryColor,
  );
}

TextStyle semiBold400Style({
  @required BuildContext? context,
  double fontSize = 14.0,
  Color? fontColor,
  bool underLine = false,
  bool lineThrough = false,
}) {
  return TextStyle(
    decoration: (underLine
        ? TextDecoration.underline
        : lineThrough
            ? TextDecoration.lineThrough
            : null),
    //  fontFamily: 'HKGrotesk',
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    fontSize: fontSize,
    color: fontColor ?? AppColors.secondaryColor,
  );
}

TextStyle semiBold500Style({
  @required BuildContext? context,
  double fontSize = 14.0,
  Color? fontColor,
  bool underLine = false,
  bool lineThrough = false,
}) {
  return TextStyle(
    decoration: (underLine
        ? TextDecoration.underline
        : lineThrough
            ? TextDecoration.lineThrough
            : null),
    //  fontFamily: 'HKGrotesk',
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.normal,
    fontSize: fontSize,
    color: fontColor ?? AppColors.secondaryColor,
  );
}

TextStyle semiBold600Style({
  @required BuildContext? context,
  double fontSize = 14.0,
  Color? fontColor,
  bool underLine = false,
  bool lineThrough = false,
}) {
  return TextStyle(
    decoration: (underLine
        ? TextDecoration.underline
        : lineThrough
            ? TextDecoration.lineThrough
            : null),
    //  fontFamily: 'HKGrotesk',
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    fontSize: fontSize,
    color: fontColor ?? AppColors.secondaryColor,
  );
}