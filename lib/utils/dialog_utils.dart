import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading({
    required BuildContext context,
    required String loadingText,
  }) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder:
          (context) => AlertDialog(
            content: Row(
              children: [
                CircularProgressIndicator(color: AppColors.primaryLight),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(loadingText, style: AppStyles.bold14Black),
                ),
              ],
            ),
          ),
    );
  }

  static void hideLoading({required BuildContext context}) {
    Navigator.pop(context);
  }

  static void showMassage({
    required BuildContext context,
    required String massage,
    String? title,
    String? posActionName,
    Function? posAction,
    String? neActionName,
    Function? neAction,
    bool barrierDismissible = true,
  }) {
    List<Widget>? actions = [];
    if (posActionName != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            if (posAction != null) {
              posAction.call();
            }
          },
          child: Center(
            child: Text(posActionName, style: AppStyles.bold16primary),
          ),
        ),
      );
      if (neAction != null) {
        actions.add(
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              neAction.call();
            },
            child: Text(neActionName!, style: AppStyles.bold20Black),
          ),
        );
      }
    }
    showDialog(
      barrierDismissible: barrierDismissible,
      context: context,
      builder:
          (context) => AlertDialog(
            content: Text(massage, style: AppStyles.bold20Black),
            title: Text(title ?? "", style: AppStyles.bold20Black),
            actions: actions,
          ),
    );
  }
}
