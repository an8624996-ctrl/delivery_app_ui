import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../Widget/CustomWidget/custom_button.dart';
import '../../AppRoute/app_route.dart';

class VerifyOtp extends StatefulWidget {
  const VerifyOtp({super.key});

  @override
  State<VerifyOtp> createState() => _VerifyOtpState();
}

class _VerifyOtpState extends State<VerifyOtp> {

  final TextEditingController otpController = TextEditingController();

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
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 182),
                    Text("Verify OTP",style: TextStyle(color: Color(0xFF139F25),fontSize: 24,fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 16),
                    Container(
                      height: 36,
                      width: 311,
                      child: Text("Enter your OTP which has been sent to your phone and completely verify your account.",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 36),

                    PinCodeTextField(
                      appContext: context,
                      length: 4,
                      controller: otpController,
                      keyboardType: TextInputType.number,
                      autoDismissKeyboard: true,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(8),
                        fieldHeight: 58,
                        fieldWidth: 58,
                        activeFillColor: Color(0xFFD7D7D7),
                        selectedFillColor: Color(0xFFD7D7D7),
                        inactiveFillColor:Color(0xFFD7D7D7),
                        activeColor: Color(0xFFD7D7D7),
                        selectedColor: Color(0xFFD7D7D7),
                        inactiveColor: Color(0xFFD7D7D7),
                      ),

                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    ),

                    SizedBox(height: 28),

                    Text("A code has been sent to your phone number",style:TextStyle(color: Color(0xFF3A3A3A),fontSize: 12,fontFamily: "Regular"),
                    ),
                    
                    SizedBox(height: 8),
                    
                    Text("Resend in 00:57",style: TextStyle(color: Color(0xFF139F25),fontSize: 14,fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 24),

                   GestureDetector(
                     onTap: (){
                       Get.toNamed(AppRoute.resetScreen);
                     },
                     child:CustomButton(
                       alignment: Alignment.center,
                       height: 48,
                       width: 335,
                       backgroundColor: Color(0xFF139F25),
                       borderRadius: BorderRadius.circular(26),
                       text: "Verify",
                       color: Color(0xFFFFFFFF),
                       fontSize: 16,
                       fontWeight: FontWeight.bold,
                       textAlign:TextAlign.center,

                     ),
                   )

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
