import 'package:event_planning_app/event_details/location_event_card.dart';
import 'package:event_planning_app/event_details/time_date_card.dart';
import 'package:event_planning_app/model/event_data.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_routes.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../firebase_utils.dart';
import '../utils/app_assets.dart';

class EventDetailsScreen extends StatefulWidget {
  final Event event;

  EventDetailsScreen({super.key, required this.event});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        title: Center(
          child: Text(
            AppLocalizations.of(context)!.editDetails,
            style: AppStyles.medium16Primary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(
                AppRoutes.eventEditRouteName,
                arguments: widget.event,
              );
            },
            icon: Icon(Icons.edit, color: AppColors.blueColor),
          ),
          IconButton(
            onPressed: () async {
              await FirebaseUtils.deleteEventFromFireStore(widget.event);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Event deleted successfully")),
              );
              Navigator.pop(context);
            },
            icon: Icon(Icons.delete, color: AppColors.redColor),
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            height: height * .3,
            margin: EdgeInsets.symmetric(horizontal: width * .04),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.primaryLight, width: 2),
              image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(widget.event.image),
              ),
            ),
          ),
          SizedBox(height: height * .01),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(widget.event.title, style: AppStyles.bold20Primary),
          ),
          TimeDateCard(dateTime: widget.event.dateTime),
          LocationEventCard(
            lat: widget.event.lat ?? 0,
            long: widget.event.long ?? 0,
          ),
          Container(
            margin: EdgeInsets.all(16),
            width: double.infinity,
            height: height * .5,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.primaryLight),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: GoogleMap(
                tiltGesturesEnabled: false,
                scrollGesturesEnabled: false,
                zoomGesturesEnabled: false,
                mapType: MapType.normal,
                initialCameraPosition: CameraPosition(
                  zoom: 17,
                  target: LatLng(30.021900, 30.984246),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              AppLocalizations.of(context)!.description,
              style: AppStyles.bold16Black,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(widget.event.description, style: AppStyles.bold16Black),
          ),
        ],
      ),
    );
  }
}
