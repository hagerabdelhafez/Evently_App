import 'package:event_planning_app/ui/home/tabs/widgets/custom_elevated_buttons.dart';
import 'package:event_planning_app/ui/home/tabs/widgets/custom_text_form_field.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:event_planning_app/utils/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../utils/app_routes.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var formKey = GlobalKey<FormState>();

  TextEditingController? nameController = TextEditingController();

  TextEditingController? emailController = TextEditingController();

  TextEditingController? passwordController = TextEditingController();

  TextEditingController? rePasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.transparentColor,
        title: Text(AppLocalizations.of(context)!.register),
      ),
      body: SingleChildScrollView(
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
                    prefixIcon: Icon(Icons.person),
                    hintText: AppLocalizations.of(context)!.name,
                    controller: nameController,
                    keyboardType: TextInputType.emailAddress,

                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return AppLocalizations.of(context)!.pleaseEnterEmail;
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: height * .02),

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
                        r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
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
                  CustomTextFormField(
                    prefixIcon: Icon(Icons.lock_outlined),
                    hintText: AppLocalizations.of(context)!.rePassword,
                    suffixIcon: Icon(Icons.remove_red_eye_outlined),
                    controller: rePasswordController,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: true,

                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return AppLocalizations.of(context)!.rePassword;
                      }
                      if (passwordController?.text !=
                          rePasswordController?.text) {
                        return AppLocalizations.of(
                          context,
                        )!.rePasswordDoesNotMatchPassword;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: height * .02),
                  CustomElevatedButtons(
                    onPressed: () {
                      register();
                    },
                    text: AppLocalizations.of(context)!.createAccount,
                  ),
                  SizedBox(height: height * .02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.alreadyHaveAccount,
                        style: AppStyles.bold14Black,
                      ),

                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          AppLocalizations.of(context)!.login,
                          style: AppStyles.bold16primary.copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.primaryLight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> register() async {
    if (formKey.currentState?.validate() == true) {
      //Navigator.of(context).pushNamed(AppRoutes.homeRouteName);
      //todo show loading
      DialogUtils.showLoading(context: context, loadingText: 'loading...');
      try {
        final credential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: emailController!.text,
          password: passwordController!.text,
        );
        //todo hide loading
        DialogUtils.hideLoading(context: context);
        //todo show massage
        DialogUtils.showMassage(
            context: context,
            massage: 'register successfully',
            title: 'success',
            posActionName: 'ok',
            posAction: () {
              Navigator.of(context).pushReplacementNamed(
                  AppRoutes.homeRouteName);
            }
        );

        print('id:${credential.user?.uid ?? ""}');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          //todo hide loading
          DialogUtils.hideLoading(context: context);
          //todo show massage
          DialogUtils.showMassage(
              context: context,
              massage: 'The password provided is too weak.',
              title: 'error',
              posActionName: 'ok'
          );
        } else if (e.code == 'email-already-in-use') {
          //todo hide loading
          DialogUtils.hideLoading(context: context);
          //todo show massage
          DialogUtils.showMassage(
              context: context,
              massage: 'The account already exists for that email.',
              title: 'error',
              posActionName: 'ok'
          );
        }
      } catch (e) {
        //todo hide loading
        DialogUtils.hideLoading(context: context);
        //todo show massage
        DialogUtils.showMassage(
            context: context,
            massage: e.toString(),
            title: 'error',
            posActionName: 'ok'
        );
      }
    }
  }
}
