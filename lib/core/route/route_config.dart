part of 'route_import_part.dart';

class AppRouter {
  static Route<dynamic> getRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case RouteName.splashRoute:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case RouteName.onboardingScreen:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case RouteName.userSelection:
        return MaterialPageRoute(builder: (_) => const UserSelection());
      case RouteName.signInScreen:
        return MaterialPageRoute(builder: (_) => const SignInScreen());
      case RouteName.signUpScreen:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case RouteName.emailVerification:
        return MaterialPageRoute(builder: (_) => const EmailVerification());
      case RouteName.forgotPasswordScreen:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      case RouteName.forgotPasswordOtpScreen:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordOtpScreen(),);
      case RouteName.setNewPasswordScreen:
        return MaterialPageRoute(builder: (_) => const SetNewPasswordScreen());
      case RouteName.resetSuccessScreen:
        return MaterialPageRoute(builder: (_) => const ResetSuccessScreen());
      case RouteName.newPasswordScreen:
        return MaterialPageRoute(builder: (_) => const NewPasswordScreen());
      case RouteName.chooseLocationScreen:
        return MaterialPageRoute(builder: (_) => const ChooseLocationScreen());
      case RouteName.chooseLocationMapScreen:
        return MaterialPageRoute(builder: (_) => const ChooseLocationMapScreen(),);
      case RouteName.customerBottomNavScreen:
        return MaterialPageRoute(builder: (_) => const CustomerBottomNavScreen(),);
      case RouteName.findVendors:
        return MaterialPageRoute(builder: (_) => const FindVendors());
      case RouteName.photographerScreen:
        return MaterialPageRoute(builder: (_) => const PhotographerScreen());
       case RouteName.photographerDetailsScreen:
        return MaterialPageRoute(builder: (_) => const PhotographerDetailsScreen(),);
        case RouteName.packagesScreen:
        return MaterialPageRoute(builder: (_) => const PackagesScreen(),);
        case RouteName.makeupArtistScreen:
        return MaterialPageRoute(builder: (_) => const MakeupArtistScreen(),);
        case RouteName.makeupArtistDetailsScreen:
        return MaterialPageRoute(builder: (_) => const MakeupArtistDetailsScreen(),);
        case RouteName.makeupPackage:
        return MaterialPageRoute(builder: (_) => const MakeupPackage(),);
       case RouteName.calendarScreen:
        return MaterialPageRoute(builder: (_) => const CalendarScreen(),);

      default:
        return unDefineRoute();
    }
  }

  static Route<dynamic> unDefineRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: Text("No Route Found")),
        body: Center(child: Text("No Route Found")),
      ),
    );
  }
}
