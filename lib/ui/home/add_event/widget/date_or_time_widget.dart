import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';

class DateOrTime extends StatefulWidget {
  final IconData iconDateOrTime;
  final String textDateOrTime;
  final String chooseDateOrTime;
  final VoidCallback onChooseClicked;
  final Color iconColor;

  const DateOrTime({
    super.key,
    required this.iconDateOrTime,
    required this.textDateOrTime,
    required this.chooseDateOrTime,
    required this.onChooseClicked,
    required this.iconColor,
  });

  @override
  State<DateOrTime> createState() => _DateOrTimeState();
}

class _DateOrTimeState extends State<DateOrTime> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(widget.iconDateOrTime, color: widget.iconColor),
        Text(
          widget.textDateOrTime,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Spacer(),
        TextButton(
          onPressed: widget.onChooseClicked,
          child: Text(
            widget.chooseDateOrTime,
            style: AppStyles.medium16Primary,
          ),
        ),
      ],
    );
  }
}
