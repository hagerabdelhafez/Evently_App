import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import '../utils/app_colors.dart';

class LocationEventCard extends StatefulWidget {
  final double lat;
  final double long;

  const LocationEventCard({super.key, required this.lat, required this.long});

  @override
  State<LocationEventCard> createState() => _LocationEventCardState();
}

class _LocationEventCardState extends State<LocationEventCard> {
  String locationMessage = 'Loading location...';

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  Future<void> _getLocation() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        widget.lat,
        widget.long,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        setState(() {
          locationMessage =
              "${place.street}, ${place.locality}, ${place.country}";
        });
      } else {
        setState(() {
          locationMessage = "Location not found";
        });
      }
    } catch (e) {
      setState(() {
        locationMessage = "Error loading location";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(
          Icons.location_disabled,
          color: AppColors.blueColor,
        ),
        title: Text(
          'Event Location',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: AppColors.primaryLight),
        ),
        subtitle: Text(
          locationMessage,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
