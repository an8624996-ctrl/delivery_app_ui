import 'package:delivery_project/Screens/SplashScreen/splash_screen.dart';
import 'package:flutter/material.dart';

import 'Screens/AppRoute/app_route.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Delivery App',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoute.splashScreen,
       getPages:AppRoute.routes,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),


    );
  }

}



