import 'package:event_planning_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

class EventTabItem extends StatefulWidget {
  final bool isSelected;
  final String eventName;
  final Color? borderColor;
  final Color? selectedBgColor;
  final TextStyle? selectedTextStyle;
  final TextStyle? unSelectedTextStyle;

  const EventTabItem({
    super.key,
    required this.isSelected,
    required this.eventName,
    this.borderColor,
    required this.selectedBgColor,
    required this.selectedTextStyle,
    required this.unSelectedTextStyle,
  });

  @override
  State<EventTabItem> createState() => _EventTabItemState();
}

class _EventTabItemState extends State<EventTabItem> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * .01),
      padding: EdgeInsets.symmetric(
        horizontal: width * .02,
        vertical: height * .002,
      ),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(46),
        border: Border.all(
          color: widget.borderColor ?? Theme.of(context).focusColor,
          width: 2,
        ),
        color:
            widget.isSelected
                ? widget.selectedBgColor
                : AppColors.transparentColor,
      ),
      child: Text(
        widget.eventName,
        style:
            widget.isSelected
                ? widget.selectedTextStyle
                : widget.unSelectedTextStyle,
      ),
    );
  }
}
