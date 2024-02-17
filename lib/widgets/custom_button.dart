import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final double? height;
  final String loadingText;
  final VoidCallback? onPressed;
  final bool disable;
  //final PageState? state;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final double fontSize;
  final BorderRadius? borderRadius;

  final TextStyle? textStyle;
  final String? iconPath;
  final Color iconColor;
  final double? iconHeight;

  const CustomButton(
      {Key? key,
      this.text = "",
      this.height,
      this.loadingText = "",
      this.onPressed,
      this.disable = false,
      this.color,
      this.textColor,
      this.borderColor,
      this.fontSize = 16.0,
      this.textStyle,
      //this.state = PageState.IDLE,
      this.borderRadius,
      this.iconPath,
      this.iconHeight,
      this.iconColor = AppColors.secondaryColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // print('working state $state');
    return ElevatedButton(
      onPressed:
          // disable || state == PageState.LOADING ? null :
          onPressed,
      style:
          // ElevatedButton.styleFrom(
          //   minimumSize:const Size(double.infinity, 50)
          // ),
          ButtonStyle(
              elevation: MaterialStateProperty.resolveWith<double>(
                // As you said you dont need elevation. I'm returning 0 in both case
                (Set<MaterialState> states) {
                  if (states.contains(MaterialState.disabled)) {
                    return 0;
                  }
                  return 0; // Defer to the widget's default.
                },
              ),
              foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
              backgroundColor: MaterialStateProperty.all<Color>(color ?? AppColors.backgroundColor),
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(
                borderRadius: borderRadius ?? const BorderRadius.all(Radius.circular(90.0)),
                side: BorderSide(color: borderColor ?? AppColors.black38),
              ))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // state == PageState.LOADING && !disable
          //     ?
          //  Padding(
          //     padding: const EdgeInsets.symmetric(vertical: 4.0),
          //     child: Container(
          //         alignment: Alignment.center,
          //         height: 20.0,
          //         width: 18.0 ,
          //         child: CircularProgressIndicator(
          //             strokeWidth: 2.2, valueColor: AlwaysStoppedAnimation<Color>(AppColors.white))),
          //   )
          //  : Container(),
          // if (iconPath != null) ...[
          //   SvgPicture.asset(
          //     iconPath!,
          //     color: iconColor,
          //     height: iconHeight,
          //   ),
          //   const SizedBox(width: 4),
          // ],
          Container(
            height: height ?? 48.0,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Text(
              text,
              style: textStyle ??
                  semiBold500Style(
                    context: context,
                    fontColor: AppColors.black38,
                    fontSize: fontSize,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
