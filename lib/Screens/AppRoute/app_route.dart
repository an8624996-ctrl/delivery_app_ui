
import 'package:delivery_project/Screens/Authentication/LoginScreen/create_account.dart';
import 'package:delivery_project/Screens/Authentication/LoginScreen/forgot_screen.dart';
import 'package:delivery_project/Screens/Authentication/LoginScreen/login_screen.dart';
import 'package:delivery_project/Screens/Authentication/LoginScreen/otp_screen.dart';
import 'package:delivery_project/Screens/Authentication/LoginScreen/reset_screen.dart';
import 'package:delivery_project/Screens/Authentication/LoginScreen/verify_otp.dart';
import 'package:delivery_project/Screens/BottomScreen/bottom_screen.dart';
import 'package:delivery_project/Screens/HomeScreen/choose_location.dart';
import 'package:delivery_project/Screens/HomeScreen/confirm_screen.dart';
import 'package:delivery_project/Screens/HomeScreen/details_screen.dart';
import 'package:delivery_project/Screens/HomeScreen/home_screen.dart';
import 'package:delivery_project/Screens/HomeScreen/last_screen.dart';
import 'package:delivery_project/Screens/HomeScreen/parcel_details.dart';
import 'package:delivery_project/Screens/HomeScreen/search_screen.dart';
import 'package:delivery_project/Screens/HomeScreen/summery_screen.dart';
import 'package:delivery_project/Screens/Onboard/onboard_screen.dart';
import 'package:delivery_project/Screens/SplashScreen/splash_screen.dart';
import 'package:delivery_project/Widget/CustomWidget/custom_nav.dart';
import 'package:get/get.dart';

class AppRoute{

  static const String splashScreen = "/splashScreen";
  static const String onboardScreen = "/onboardScreen";
  static const String loginScreen = "/loginScreen";
  static const String forgotScreen = "/forgotScreen";
  static const String verifyScreen = "/verifyScreen";
  static const String resetScreen = "/resetScreen";
  static const String otpScreen = "/otpScreen";
  static const String createScreen = "/createScreen";
  static const String bottomScreen = "/bottomScreen";
  static const String homeScreen = "/homeScreen";
  static const String customNav = "/customNav";
  static const String chooseScreen= "/chooseScreen";
  static const String parcelDetails= "/parcelDetails";
  static const String detailsScreen= "/detailsScreen";
  static const String summeryScreen= "/summeryScreen";
  static const String searchScreen= "/searchScreen";
  static const String lastScreen= "/lastScreen";
  static const String confirmScreen= "/confirmScreen";





  static List<GetPage> routes = [

    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: onboardScreen, page: () => OnboardScreen()),
    GetPage(name: loginScreen, page: () => LoginScreen()),
    GetPage(name: forgotScreen, page: () => ForgotScreen()),
    GetPage(name: verifyScreen, page: () => VerifyOtp()),
    GetPage(name: resetScreen, page: () => ResetScreen()),
    GetPage(name: otpScreen, page: () => OtpScreen()),
    GetPage(name: createScreen, page: () => CreateAccount()),
    GetPage(name: bottomScreen, page: () => BottomScreen()),
    GetPage(name: homeScreen, page: () => HomeScreen()),
    GetPage(name: customNav, page: () => CustomNav()),
    GetPage(name: chooseScreen, page: () => ChooseLocation()),
    GetPage(name: parcelDetails, page: () => ParcelDetails()),
    GetPage(name: detailsScreen, page: () => DetailsScreen()),
    GetPage(name: summeryScreen, page: () => SummeryScreen()),
    GetPage(name: searchScreen, page: () => SearchScreen()),
    GetPage(name: lastScreen, page: () => LastScreen()),
    GetPage(name: confirmScreen, page: () => ConfirmScreen()),


  ];

}


