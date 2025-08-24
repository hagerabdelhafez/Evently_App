import 'package:event_planning_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../../utils/app_styles.dart';

typedef OnValidator = String? Function(String?)?;

class CustomTextFormField extends StatefulWidget {
  final Color borderSideColor;
  final String? hintText;
  final TextStyle? hintStyle;
  final String? labelText;
  final TextStyle? labelStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final OnValidator validator;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final Brightness? keyboardAppearance;
  final bool obscureText;
  final int? maxLines;

  const CustomTextFormField({
    super.key,
    this.borderSideColor = AppColors.greyColor,
    this.hintText,
    this.hintStyle,
    this.labelText,
    this.labelStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.keyboardAppearance,
    this.obscureText = false,
    this.maxLines,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * .04),
      child: TextFormField(
        maxLines: widget.obscureText ? 1 : widget.maxLines,
        obscureText: widget.obscureText,
        obscuringCharacter: '*',
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        keyboardAppearance: widget.keyboardAppearance,
        decoration: InputDecoration(
          border: builtDecorationBorder(
            borderSideColor: widget.borderSideColor,
          ),
          enabledBorder: builtDecorationBorder(
            borderSideColor: widget.borderSideColor,
          ),
          focusedBorder: builtDecorationBorder(
            borderSideColor: widget.borderSideColor,
          ),
          errorBorder: builtDecorationBorder(
            borderSideColor: AppColors.redColor,
          ),
          focusedErrorBorder: builtDecorationBorder(
            borderSideColor: AppColors.redColor,
          ),
          hintText: widget.hintText,
          hintStyle: widget.hintStyle ?? AppStyles.medium16Gray,
          labelText: widget.labelText,
          labelStyle: widget.labelStyle ?? AppStyles.medium16Gray,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.suffixIcon,
        ),
        validator: widget.validator,
      ),
    );
  }

  OutlineInputBorder builtDecorationBorder({required Color borderSideColor}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 1, color: borderSideColor),
    );
  }
}
