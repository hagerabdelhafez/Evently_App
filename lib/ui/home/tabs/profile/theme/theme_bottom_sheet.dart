import 'package:event_planning_app/providers/app_theme_provider.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * .04,
        vertical: height * .04,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () {
              themeProvider.changeTheme(ThemeMode.dark);
            },
            child:
                themeProvider.appTheme == ThemeMode.dark
                    ? getSelectThemeItem(
                      textTheme: AppLocalizations.of(context)!.dark,
                    )
                    : getUnSelectThemeItem(
                      textTheme: AppLocalizations.of(context)!.dark,
                    ),
          ),
          SizedBox(height: height * .02),
          InkWell(
            onTap: () {
              themeProvider.changeTheme(ThemeMode.light);
            },
            child:
                themeProvider.appTheme == ThemeMode.light
                    ? getSelectThemeItem(
                      textTheme: AppLocalizations.of(context)!.light,
                    )
                    : getUnSelectThemeItem(
                      textTheme: AppLocalizations.of(context)!.light,
                    ),
          ),
        ],
      ),
    );
  }

  Widget getSelectThemeItem({required String textTheme}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(textTheme, style: AppStyles.bold20Primary),
        Icon(Icons.check_circle, size: 35, color: AppColors.primaryLight),
      ],
    );
  }

  Widget getUnSelectThemeItem({required String textTheme}) {
    return Text(textTheme, style: AppStyles.bold20Black);
  }
}
