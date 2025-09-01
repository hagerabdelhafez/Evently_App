import 'package:event_planning_app/utils/app_routes.dart';
import 'package:flutter/material.dart';

import 'app_assets.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, AppRoutes.onBoardingRouteName);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Navigator.pushNamed(context, PageRoutesName.login);
    return Scaffold(
      body: Center(child: Image.asset(AppAssets.logo, height: 185)),
    );
  }
}
