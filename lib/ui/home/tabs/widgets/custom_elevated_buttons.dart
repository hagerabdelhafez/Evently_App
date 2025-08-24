import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';

class CustomElevatedButtons extends StatefulWidget {
  final VoidCallback onPressed;
  final String text;
  final TextStyle? style;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final Color? borderSide;
  final bool icon;
  final Widget? iconWidget;

  const CustomElevatedButtons({
    super.key,
    required this.onPressed,
    required this.text,
    this.style,
    this.backgroundColor = AppColors.primaryLight,
    this.textStyle,
    this.borderSide,
    this.icon = false,
    this.iconWidget,
  });

  @override
  State<CustomElevatedButtons> createState() => _CustomElevatedButtonsState();
}

class _CustomElevatedButtonsState extends State<CustomElevatedButtons> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * .04),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: widget.backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: widget.borderSide ?? AppColors.primaryLight,
            ),
          ),
          padding: EdgeInsets.symmetric(vertical: height * .02),
        ),
        onPressed: widget.onPressed,
        child:
            widget.icon
                ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    widget.iconWidget!,
                    SizedBox(width: width * .02),
                    Text(
                      widget.text,
                      style: widget.textStyle ?? AppStyles.medium20White,
                    ),
                  ],
                )
                : Text(
                  widget.text,
                  style: widget.textStyle ?? AppStyles.medium20White,
                ),
      ),
    );
  }
}
