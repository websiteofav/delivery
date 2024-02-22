import 'package:deliver/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final Function? onChanged;
  final Function? onFieldSubmitted;
  final String? initialValue;
  final bool scrollPaddingRequired;
  final int? maxLength;
  final String? hintText;
  final bool autoFocus;
  final Color? backgroundColor;
  final bool suffixTypeTextButton;
  final bool enabled;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onSuffixClick;
  final VoidCallback? onPrefixClick;
  final TextStyle? textStyle;
  final TextInputType? textInputType;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization? textCapitalization;
  final bool isError;
  final bool enableCopyPaste;
  final FocusNode? focusNode;
  final Function? onTap;
  final TextAlign? textAlign;
  final String? Function(String?)? validator;
  final BorderSide? borderSide;
  final TextInputAction? textInputAction;
  const CustomTextField({
    Key? key,
    this.textStyle,
    this.initialValue,
    this.scrollPaddingRequired = false,
    this.controller,
    this.hintText,
    this.autoFocus = false,
    this.backgroundColor,
    this.onChanged,
    this.onFieldSubmitted,
    this.maxLength,
    this.suffixTypeTextButton = false,
    this.enabled = true,
    this.isError = false,
    this.prefixIcon,
    this.suffixIcon,
    this.onPrefixClick,
    this.onSuffixClick,
    this.textInputType,
    this.inputFormatters,
    this.textCapitalization,
    this.enableCopyPaste = true,
    this.focusNode,
    this.onTap,
    this.textAlign,
    this.validator,
    this.borderSide,
    this.textInputAction,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textAlign: textAlign ?? TextAlign.start,
      onTap: onTap as void Function()?,
      focusNode: focusNode,
      enableInteractiveSelection: enableCopyPaste,
      style: textStyle,
      enabled: enabled,
      initialValue: initialValue,
      validator: validator,
      scrollPadding: scrollPaddingRequired
          ? EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom)
          : const EdgeInsets.all(20.0),
      cursorColor: AppColors.secondaryColor,
      //  textCapitalization: textCapitalization ?? TextCapitalization.characters,
      // keyboardType: textInputType,
      inputFormatters: inputFormatters,
      controller: controller,
      onChanged: onChanged as void Function(String)?,
      onFieldSubmitted: onFieldSubmitted as void Function(String)?,
      maxLines: maxLength,
      textInputAction: textInputAction,
      autofocus: autoFocus,
      decoration: buildInputDecoration(hintText, onSuffixClick,
          isError: isError,
          prefixIcon: prefixIcon,
          onPrefixClick: onPrefixClick,
          suffixTypeTextButton: suffixTypeTextButton,
          context: context,
          suffixIcon: suffixIcon,
          backgroundColor: backgroundColor),
    );
  }

  InputDecoration buildInputDecoration(String? hintText, VoidCallback? onSuffixClick,
      {Color? backgroundColor,
      bool isError = false,
      bool suffixTypeTextButton = false,
      VoidCallback? onPrefixClick,
      Widget? prefixIcon,
      Widget? suffixIcon,
      BuildContext? context}) {
    return InputDecoration(
        filled: false,
        fillColor: backgroundColor ?? AppColors.greyBackgroundCOlor,
        // errorStyle: isError ? TextStyle(color: AppColors.error400) : TextStyle(),
        prefixIcon: prefixIcon,
        contentPadding: const EdgeInsets.symmetric(horizontal: 4),
        suffixIcon: suffixIcon != null ? IconButton(onPressed: onSuffixClick, icon: suffixIcon) : null,
        hintText: hintText,
        counterText: '',
        enabledBorder: OutlineInputBorder(
          borderSide: borderSide ?? const BorderSide(color: AppColors.black38),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.secondaryColor),
        ),
        border: OutlineInputBorder(borderSide: borderSide ?? BorderSide.none));
  }
}
