import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Widget/CustomWidget/custom_button.dart';
import '../../AppRoute/app_route.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 62),
              Center(
                child: Column(
                  children: [
                    Container(
                      //height: 36,
                      //width: 311,
                      child: Text("Forgot Password",style: TextStyle(color: Color(0xFF139F25),fontSize: 24,fontWeight: FontWeight.bold),
                      ),
                    ),

                    SizedBox(height: 16),

                    Container(
                      height: 54,
                      width: 273,
                      child: Text("Enter the phone number associated with your account and we’ll send you OTP to reset your password",
                        style: TextStyle(color: Color(0xFF757575),
                          fontSize: 12,
                          fontFamily: "Regular",
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 36),
              //Padding(padding: EdgeInsets.symmetric(horizontal: 20),
                Text(" Phone",style: TextStyle(color: Color(0xFF333333),fontSize: 14,fontWeight: FontWeight.bold),
                ),


              SizedBox(height: 8),
              SizedBox(
                height: 34,
                width: 410,
                child: TextField(
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: "Ex : +980010101010",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                  ),
                ),
              ),

              SizedBox(height: 24),

              Center(
                child: GestureDetector(
                  onTap: (){
                    Get.toNamed(AppRoute.verifyScreen);
                  },
                 child: CustomButton(
                    alignment: Alignment.center,
                    height: 48,
                    width: 335,
                    backgroundColor: Color(0xFF139F25),
                    borderRadius: BorderRadius.circular(26),
                    text: "Confirm",
                    color: Color(0xFFFFFFFF),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    textAlign:TextAlign.center,
                  ),
                ),
              )


            ],
          ),
        ),
      ),
    );
  }
}
