import 'package:event_planning_app/ui/home/tabs/widgets/custom_elevated_buttons.dart';
import 'package:event_planning_app/ui/home/tabs/widgets/custom_text_form_field.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_routes.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var formKey = GlobalKey<FormState>();

  TextEditingController? emailController = TextEditingController();

  TextEditingController? passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(child: Image(image: AssetImage(AppAssets.logo))),
              SizedBox(height: height * .04),
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [
                    CustomTextFormField(
                      prefixIcon: Icon(Icons.mail),
                      hintText: AppLocalizations.of(context)!.email,
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,

                      validator: (text) {
                        if (text == null || text.trim().isEmpty) {
                          return AppLocalizations.of(context)!.pleaseEnterEmail;
                        }
                        final bool emailValid = RegExp(
                          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                        ).hasMatch(text.trim());
                        if (!emailValid) {
                          return AppLocalizations.of(
                            context,
                          )!.pleaseEnterValidEmail;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: height * .02),
                    CustomTextFormField(
                      prefixIcon: Icon(Icons.lock_outlined),
                      hintText: AppLocalizations.of(context)!.password,
                      suffixIcon: Icon(Icons.remove_red_eye_outlined),
                      controller: passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: true,

                      validator: (text) {
                        if (text == null || text.trim().isEmpty) {
                          return AppLocalizations.of(
                            context,
                          )!.pleaseEnterPassword;
                        }
                        if (text.length < 6) {
                          return AppLocalizations.of(
                            context,
                          )!.passwordMustBe6CharsAtLeast;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: height * .01),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            AppLocalizations.of(context)!.forgetPassword,
                            style: AppStyles.bold16primary.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primaryLight,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * .02),
                    CustomElevatedButtons(
                      onPressed: () {
                        login();
                      },
                      text: AppLocalizations.of(context)!.login,
                    ),
                    SizedBox(height: height * .02),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.dontHaveAccount,
                          style: AppStyles.bold14Black,
                        ),

                        InkWell(
                          onTap: () {
                            //todo:navigator to register_screen
                            Navigator.of(
                              context,
                            ).pushNamed(AppRoutes.registerRouteName);
                          },
                          child: Text(
                            AppLocalizations.of(context)!.createAccount,
                            style: AppStyles.bold16primary.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primaryLight,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * .02),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Divider(
                            color: AppColors.primaryLight,
                            thickness: 2,
                            endIndent: width * .04,
                            indent: width * .10,
                          ),
                        ),
                        Text(
                          AppLocalizations.of(context)!.or,
                          style: AppStyles.bold14primary,
                        ),
                        Expanded(
                          child: Divider(
                            color: AppColors.primaryLight,
                            thickness: 2,
                            indent: width * .04,
                            endIndent: width * .10,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * .02),
                    CustomElevatedButtons(
                      backgroundColor: AppColors.transparentColor,
                      textStyle: AppStyles.medium16Primary,
                      icon: true,
                      iconWidget: Image.asset(AppAssets.google),
                      onPressed: () {
                        login();
                      },
                      text: AppLocalizations.of(context)!.loginWithGoogle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void login() {
    if (formKey.currentState?.validate() == true) {
      Navigator.of(context).pushNamed(AppRoutes.homeRouteName);
    }
  }
}
