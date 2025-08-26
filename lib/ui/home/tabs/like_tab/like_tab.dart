import 'package:event_planning_app/ui/home/tabs/home_tabs/widget/event_item.dart';
import 'package:event_planning_app/ui/home/tabs/widgets/custom_text_form_field.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../../providers/event_list_provider.dart';


class LikeTab extends StatefulWidget {
  const LikeTab({super.key});

  @override
  State<LikeTab> createState() => _LikeTabState();
}
class _LikeTabState extends State<LikeTab> {
  TextEditingController? searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<EventListProvider>(context, listen: false)
          .getAllFavouriteEvent();
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var eventListProvider = Provider.of<EventListProvider>(context);
    return SafeArea(
      child: Column(
        children: [
          CustomTextFormField(
            borderSideColor: AppColors.primaryLight,
            hintText: AppLocalizations.of(context)!.search,
            hintStyle: AppStyles.bold14primary,
            prefixIcon: Icon(Icons.search, color: AppColors.primaryLight),
            controller: searchController,
          ),
          Expanded(
            child: eventListProvider.favouriteEventList.isEmpty ?
            Center(child: Text(
              AppLocalizations.of(context)!.noFavouriteEventsfound,
              style: AppStyles.bold20Black,),) :
            ListView.separated(
              padding: EdgeInsets.symmetric(vertical: height * .02),
              itemBuilder: (context, index) {
                return EventItem(
                    event: eventListProvider.favouriteEventList[index]);
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: height * .02);
              },
              itemCount: eventListProvider.favouriteEventList.length,
            ),
          ),
        ],
      ),
    );
  }
}
