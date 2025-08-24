import 'package:event_planning_app/providers/app_language_provider.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class LanguageBottomSheet extends StatefulWidget {
  const LanguageBottomSheet({super.key});

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var languageProvider = Provider.of<AppLanguageProvider>(context);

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
              languageProvider.changeLanguage('en');
            },
            child:
                languageProvider.appLanguage == 'en'
                    ? getSelectLanguageItem(
                      textLanguage: AppLocalizations.of(context)!.english,
                    )
                    : getUnSelectLanguageItem(
                      textLanguage: AppLocalizations.of(context)!.english,
                    ),
          ),
          SizedBox(height: height * .02),
          InkWell(
            onTap: () {
              languageProvider.changeLanguage('ar');
            },
            child:
                languageProvider.appLanguage == 'ar'
                    ? getSelectLanguageItem(
                      textLanguage: AppLocalizations.of(context)!.arabic,
                    )
                    : getUnSelectLanguageItem(
                      textLanguage: AppLocalizations.of(context)!.arabic,
                    ),
          ),
        ],
      ),
    );
  }

  Widget getSelectLanguageItem({required String textLanguage}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(textLanguage, style: AppStyles.bold20Primary),
        Icon(Icons.check_circle, size: 35, color: AppColors.primaryLight),
      ],
    );
  }

  Widget getUnSelectLanguageItem({required String textLanguage}) {
    return Text(textLanguage, style: AppStyles.bold20Black);
  }
}
