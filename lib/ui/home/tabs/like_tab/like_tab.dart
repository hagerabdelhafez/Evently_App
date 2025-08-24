import 'package:event_planning_app/ui/home/tabs/widgets/custom_text_form_field.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LikeTab extends StatefulWidget {
  const LikeTab({super.key});

  @override
  State<LikeTab> createState() => _LikeTabState();
}

class _LikeTabState extends State<LikeTab> {
  TextEditingController? searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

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
            child: ListView.separated(
              padding: EdgeInsets.symmetric(vertical: height * .02),
              itemBuilder: (context, index) {
                return Container();
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: height * .02);
              },
              itemCount: 20,
            ),
          ),
        ],
      ),
    );
  }
}
