import 'package:event_planning_app/providers/event_list_provider.dart';
import 'package:event_planning_app/ui/home/tabs/home_tabs/widget/event_item.dart';
import 'package:event_planning_app/ui/home/tabs/home_tabs/widget/event_tab_item.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_routes.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  @override
  Widget build(BuildContext context) {
    var eventListProvider = Provider.of<EventListProvider>(context);
    eventListProvider.getEventNameList(context);
    eventListProvider.getAllEvents();
    var height = MediaQuery
        .of(context)
        .size
        .height;
    var width = MediaQuery
        .of(context)
        .size
        .width;

    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(30),
            bottomLeft: Radius.circular(30),
          ),
        ),

        title: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.welcomeBack,
                  style: AppStyles.regular14White,
                ),
                Text('Route Academy', style: AppStyles.bold20White),
              ],
            ),
            Spacer(),
            Icon(Icons.light_mode, color: AppColors.whiteColor, size: 25),
            Container(
              margin: EdgeInsets.only(left: width * .02),
              padding: EdgeInsets.symmetric(
                horizontal: width * .02,
                vertical: height * .01,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: AppColors.whiteColor,
              ),
              child: Text(
                AppLocalizations.of(context)!.en,
                style: AppStyles.bold14primary,
              ),
            ),
          ],
        ),
        bottom: AppBar(
          backgroundColor: Theme
              .of(context)
              .primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(30),
              bottomLeft: Radius.circular(30),
            ),
          ),

          toolbarHeight: height * .1,
          title: Column(
            children: [
              Row(
                children: [
                  Image.asset(AppAssets.map),
                  SizedBox(width: width * .02),
                  Text('Cairo', style: AppStyles.regular14White),
                ],
              ),
              SizedBox(height: height * .01),
              DefaultTabController(
                length: eventListProvider.eventsNameList.length,
                child: TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  labelPadding: EdgeInsets.zero,
                  indicatorColor: AppColors.transparentColor,
                  dividerColor: AppColors.transparentColor,
                  onTap: (index) {
                    eventListProvider.changeSelectedIndex(index);
                  },
                  tabs:
                  eventListProvider.eventsNameList.map((eventName) {
                    return EventTabItem(
                      selectedTextStyle:
                      Theme
                          .of(context)
                          .textTheme
                          .headlineMedium,
                      unSelectedTextStyle:
                      Theme
                          .of(context)
                          .textTheme
                          .headlineSmall,
                      isSelected:
                      eventListProvider.selectIndex ==
                          eventListProvider.eventsNameList.indexOf(
                            eventName,
                          ),
                      eventName: eventName,
                      selectedBgColor: Theme
                          .of(context)
                          .focusColor,
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child:
            eventListProvider.filterEventList.isEmpty
                ? Center(
              child: Text(
                AppLocalizations.of(context)!.notEventsfound,
                style: AppStyles.bold20Black,
              ),
            )
                :
            ListView.separated(
              padding: EdgeInsets.symmetric(vertical: height * .02),
              itemBuilder: (context, index) {
                return InkWell(onTap: () {
                  Navigator.pushNamed(context, AppRoutes.eventDetailsRouteName,
                      arguments: eventListProvider.eventList[index]
                  );
                },
                  child: EventItem(
                    event: eventListProvider.eventList[index],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: height * .02);
              },
              itemCount: eventListProvider.filterEventList.length,
            ),
          ),
        ],
      ),
    );
  }
}
