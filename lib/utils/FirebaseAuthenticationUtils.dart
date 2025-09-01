import 'dart:developer';

import 'package:event_planning_app/utils/app_routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../ui/auth/snackbarservice.dart';

abstract class FirebaseAuthenticationUtils {
  static Future<bool> createUserWithEmailAndPassword({
    required String emailAddress,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailAddress,
            password: password,
          );

      log(credential.user!.uid);

      SnackBarService.showSuccessMessage("Account Created Successfully");
      return Future.value(true);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
        SnackBarService.showErrorMessage(e.message ?? "Something went wrong");
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
        SnackBarService.showErrorMessage(e.message ?? "Something went wrong");
      }

      return Future.value(false);
    } catch (e) {
      print("---------------------");
      print(e);
      SnackBarService.showErrorMessage("Something went wrong");
      return Future.value(false);
    }
  }

  static Future<bool> signInWithEmailAndPassword({
    required String emailAddress,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailAddress,
        password: password,
      );
      SnackBarService.showSuccessMessage("Logged In Successfully");
      return Future.value(true);
    } on FirebaseAuthException catch (e) {
      log(e.code);
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
        SnackBarService.showErrorMessage(e.message ?? "Something went wrong");
      } else if (e.code == 'invalid-credential') {
        print('Wrong password provided for that user.');
        SnackBarService.showErrorMessage(e.message ?? "Something went wrong");
      }
      return Future.value(false);
    } catch (e) {
      print(e);
      SnackBarService.showErrorMessage("Something went wrong");
      return Future.value(false);
    }
  }

  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  static Future<UserCredential?> signInWithGoogle() async {
    try {
      await _googleSignIn.initialize(
        serverClientId: dotenv.env['SERVER_CLIENT_ID'],
      );
      final GoogleSignInAccount result = await _googleSignIn.authenticate();
      final googleAuth = result.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      return await FirebaseAuth.instance.signInWithCredential(credential);
    } catch (e) {
      print('google sign-in error $e');
    }
    return null;
  }

  static Future<void> loginWithGoogle(BuildContext context) async {
    try {
      await signInWithGoogle();
      SnackBarService.showSuccessMessage("Logged In Successfully");
      Navigator.of(context).pushNamed(AppRoutes.homeRouteName);
    } catch (e) {
      SnackBarService.showErrorMessage(e.toString());
    }
  }
}
