import 'package:flutter/material.dart';
import 'package:ishaar/core/routes/app_pages.dart';
import 'package:ishaar/features/approval/view/approval_screen.dart';
import 'package:ishaar/features/lang/view/language_screen.dart';
import 'package:ishaar/features/login/view/login_sereen.dart';
import 'package:ishaar/features/main/view/main_screen.dart';
import 'package:ishaar/features/notifications/view/notifications_screen.dart';
import 'package:ishaar/features/onboarding/view/onboarding_screen.dart';
import 'package:ishaar/features/otp/view/otp_screen.dart';
import 'package:ishaar/features/scheduled_notifications/view/scheduled_notifications_screen.dart';
import 'package:ishaar/features/setting/view/setting_screen.dart';
import 'package:ishaar/features/splash/view/splash_screen.dart';
import 'package:ishaar/features/theme/view/theme_screen.dart';

class AppRoutes {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppPages.splashScreen:
        return MaterialPageRoute(
          builder: (context) {
            return SplashScreen();
          },
        );
      case AppPages.onBoardingScreen:
        return MaterialPageRoute(
          builder: (context) {
            return OnBoardingScreen();
          },
        );
      case AppPages.otpScreen:
        return MaterialPageRoute(
          builder: (context) {
            final otpKey = settings.arguments as String;
            return OtpScreen(otpKey: otpKey);
          },
        );
      case AppPages.loginSereen:
        return MaterialPageRoute(
          builder: (context) {
            return Login();
          },
        );
      case AppPages.mainScreen:
        return MaterialPageRoute(
          builder: (context) {
            return MainScreen();
          },
        );
      case AppPages.notificationsScreen:
        return MaterialPageRoute(
          builder: (context) {
            return NotificationsScreen();
          },
        );
      case AppPages.scheduledNotificationsScreen:
        return MaterialPageRoute(
          builder: (context) {
            return ScheduledNotificationsScreen();
          },
        );
      case AppPages.languageScreen:
        return MaterialPageRoute(
          builder: (context) {
            return LanguageScreen();
          },
        );
      case AppPages.themeScreen:
        return MaterialPageRoute(
          builder: (context) {
            return ThemeScreen();
          },
        );
      case AppPages.settingScreen:
        return MaterialPageRoute(
          builder: (context) {
            return SettingScreen();
          },
        );
      case AppPages.approvalScreen:
        return MaterialPageRoute(
          builder: (context) {
            return ApprovalScreen();
          },
        );

      default:
        return null;
    }
  }

  static Future<dynamic> pushNamed(String routeName, {dynamic args}) {
    return navigatorKey.currentState!.pushNamed(routeName, arguments: args);
  }

  static Future<dynamic> pushNamedAndRemoveUntil(
    String routeName,
    String untilRoute, {
    dynamic args,
  }) {
    return navigatorKey.currentState!.pushNamedAndRemoveUntil(
      routeName,
      ModalRoute.withName(untilRoute),
      arguments: args,
    );
  }

  static void back() {
    navigatorKey.currentState!.pop();
  }

  static void backToRoot() {
    navigatorKey.currentState!.popUntil(
      (Route<dynamic> route) => route.isFirst,
    );
  }

  static Future<dynamic> startNewRoute(String routeName, {dynamic args}) {
    return navigatorKey.currentState!.pushNamedAndRemoveUntil(
      routeName,
      (Route<dynamic> route) => false,
      arguments: args,
    );
  }
}
