import 'package:event_planning_app/ui/home/tabs/manager/app_manager.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class MapTab extends StatefulWidget {
  const MapTab({super.key});

  @override
  State<MapTab> createState() => _MapTabState();
}

class _MapTabState extends State<MapTab> {
  late AppProvider appProvider;

  @override
  void initState() {
    super.initState();
    AppProvider appProvider = Provider.of<AppProvider>(context, listen: false);
    appProvider.getLocation();
    appProvider.selectedLocationListeners();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Consumer<AppProvider>(
        builder:
            (context, provider, child) =>
            Scaffold(
              floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  appProvider.getLocation();
                },
                backgroundColor: AppColors.primaryLight,
                child: Icon(Icons.gps_fixed, color: AppColors.whiteColor,),
              ),
              body: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: GoogleMap(
                      markers: provider.markers,
                      mapType: MapType.normal,
                      onMapCreated: (mapController) {
                        provider.mapController = mapController;
                      },
                      initialCameraPosition: provider.cameraPosition,
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}
