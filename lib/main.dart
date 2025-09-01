import 'package:bot_toast/bot_toast.dart';
import 'package:event_planning_app/providers/app_language_provider.dart';
import 'package:event_planning_app/providers/app_theme_provider.dart';
import 'package:event_planning_app/providers/event_list_provider.dart';
import 'package:event_planning_app/ui/auth/login/login_screen.dart';
import 'package:event_planning_app/ui/auth/register/register_screen.dart';
import 'package:event_planning_app/ui/home/add_event/add_event.dart';
import 'package:event_planning_app/ui/home/add_event/widget/pick_event_map_screen.dart';
import 'package:event_planning_app/ui/home/home_screen.dart';
import 'package:event_planning_app/ui/home/tabs/manager/app_manager.dart';
import 'package:event_planning_app/utils/app_routes.dart';
import 'package:event_planning_app/utils/app_theme.dart';
import 'package:event_planning_app/utils/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import 'event_details/event_details_screen.dart';
import 'event_details/event_edit_screen.dart';
import 'model/event_data.dart';
import 'model/on_boarding.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppLanguageProvider()),
        ChangeNotifierProvider(create: (_) => AppThemeProvider()),
        ChangeNotifierProvider(create: (_) => EventListProvider()),
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splashScreenRouteName,

      routes: {
        AppRoutes.splashScreenRouteName: (context) => SplashView(),

        AppRoutes.onBoardingRouteName: (context) => OnBoardingScreen(),
        AppRoutes.homeRouteName: (context) => const HomeScreen(),
        AppRoutes.loginRouteName: (context) => const LoginScreen(),
        AppRoutes.registerRouteName: (context) => const RegisterScreen(),
        AppRoutes.addEventRouteName: (context) => const AddEvent(),
        AppRoutes.onboardingRouteName: (context) => OnBoardingScreen(),
        AppRoutes.pickMapRouteName: (context) => PickEventMapScreen(),
      },

      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.eventDetailsRouteName) {
          final event = settings.arguments as Event;
          return MaterialPageRoute(
            builder: (_) => EventDetailsScreen(event: event),
            settings: settings,
          );
        }
        if (settings.name == AppRoutes.eventEditRouteName) {
          final event = settings.arguments as Event;
          return MaterialPageRoute(
            builder: (_) => EventEditScreen(event: event),
            settings: settings,
          );
        }
        return null;
      },

      locale: Locale(languageProvider.appLanguage),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,
      builder: BotToastInit(),
      navigatorObservers: [BotToastNavigatorObserver()],
    );
  }
}
