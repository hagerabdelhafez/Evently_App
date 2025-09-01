import 'package:event_planning_app/ui/home/tabs/manager/app_manager.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../utils/app_colors.dart';

class PickEventMapScreen extends StatefulWidget {
  const PickEventMapScreen({super.key});

  @override
  State<PickEventMapScreen> createState() => _PickEventMapScreenState();
}

class _PickEventMapScreenState extends State<PickEventMapScreen> {
  late AppProvider appProvider;

  @override
  void initState() {
    super.initState();
    AppProvider appProvider = Provider.of<AppProvider>(context, listen: false);
    appProvider.getLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder:
          (context, provider, child) => Scaffold(
            floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                appProvider.getLocation();
              },
              backgroundColor: AppColors.primaryLight,
              foregroundColor: AppColors.whiteColor,

              child: Icon(Icons.gps_fixed, color: AppColors.whiteColor),
            ),
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: GoogleMap(
                    onTap: (location) {
                      appProvider.setEventLocation(location);
                      Navigator.pop(context);
                    },
                    markers: provider.markers,
                    mapType: MapType.normal,
                    onMapCreated: (mapController) {
                      provider.mapController = mapController;
                    },
                    initialCameraPosition: provider.cameraPosition,
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(16),
                  width: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: AppColors.primaryLight),
                  child: Text(
                    'Tap on Location To Select',
                    style: AppStyles.bold16White,
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
