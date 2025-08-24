import 'package:event_planning_app/ui/home/tabs/home_tabs/home_tab.dart';
import 'package:event_planning_app/ui/home/tabs/like_tab/like_tab.dart';
import 'package:event_planning_app/ui/home/tabs/map_tab/map_tab.dart';
import 'package:event_planning_app/ui/home/tabs/profile/profile_tab.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tabs = [HomeTab(), MapTab(), LikeTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Theme(
        data: Theme.of(
          context,
        ).copyWith(canvasColor: Theme.of(context).primaryColor),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            selectedIndex = index;
            setState(() {});
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.whiteColor,

          items: [
            builtBottomNavigationBarItem(
              iconName: AppAssets.home,
              label: AppLocalizations.of(context)!.home,
            ),
            builtBottomNavigationBarItem(
              iconName: AppAssets.map,
              label: AppLocalizations.of(context)!.map,
            ),
            builtBottomNavigationBarItem(
              iconName: AppAssets.like,
              label: AppLocalizations.of(context)!.like,
            ),
            builtBottomNavigationBarItem(
              iconName: AppAssets.profile,
              label: AppLocalizations.of(context)!.profile,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppRoutes.addEventRouteName);
        },
        child: Icon(Icons.add, color: AppColors.whiteColor, size: 40),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: tabs[selectedIndex],
    );
  }

  BottomNavigationBarItem builtBottomNavigationBarItem({
    required String label,
    required String iconName,
  }) {
    return BottomNavigationBarItem(
      icon: ImageIcon(AssetImage(iconName)),
      label: label,
    );
  }
}
