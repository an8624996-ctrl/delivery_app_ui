

import 'package:delivery_project/Screens/Onboard/onboard_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {


  void initState(){

    super.initState();

    Future.delayed(Duration(seconds: 3),(){

      Navigator.pushReplacement(

          context,

          MaterialPageRoute(builder: (context) => const OnboardScreen()),

      );
    },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Color(0xFF139F25),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 45,vertical: 65),
          child: Container(
            alignment: Alignment.center,
            height: 192,
            width: 192,
            decoration: BoxDecoration(
              color:Color(0xFFFFFFFF),
              shape: BoxShape.circle,
              border: Border.all(
                color: Color(0xFF000000),
                width: 1,
              )
            ),

            child: Text("logo",style: TextStyle(color: Color(0xFF000000),fontSize: 50,fontFamily: "Regular"),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
