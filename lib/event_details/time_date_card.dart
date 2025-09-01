import 'package:event_planning_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeDateCard extends StatelessWidget {
  final DateTime dateTime;

  const TimeDateCard({super.key, required this.dateTime});

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat.yMMMd().format(dateTime); // 31 Aug 2025
    String formattedTime = DateFormat.jm().format(dateTime); // 3:45 PM

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.calendar_today, color: Colors.blue),
        title: Text(
          formattedDate,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: AppColors.primaryLight),
        ),
        subtitle: Text(
          formattedTime,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
