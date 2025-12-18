
import 'package:delivery_project/Widget/CustomWidget/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../AppRoute/app_route.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        
        child: Container(
          padding: EdgeInsets.symmetric(horizontal:32 ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50),
                Center(
                  child: Column(
                    
                    children: [
                      Text("Welcome Back",style: TextStyle(color: Color(0xFF139F25),fontSize: 24,fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 16),
                      Container(
                        height: 36,
                        width: 277,
                        child: Text("Log in to continue shopping and enjoy personalized offers",
                          style: TextStyle(color: Color(0xFF757575),
                              fontSize: 12,
                              fontWeight: FontWeight.normal),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24),



                  //padding: const EdgeInsets.only(left: 20,right: 20),
                   Text(
                    "Email or Phone Number",
                    style: TextStyle(
                      color: Color(0xFF000000),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left,
                  ),


                SizedBox(height: 8),

                SizedBox(
                  height: 36,
                  width: 410,
                  child: TextField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: "Enter your email address",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                Text(
                  "Password",
                  style: TextStyle(
                    color: Color(0xFF000000),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.left,
                ),

                SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 36,
                      width: 370,
                      child: TextField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: "Enter Password",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 14),
                            child: Image.asset("assets/images/hide.png",
                              height: 16,
                              width: 16,
                              color: Color(0xFF6C7278),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16),
                
               GestureDetector(
                 onTap: (){
                   Get.toNamed(AppRoute.forgotScreen);
                 },
                 child:SizedBox(
                   height: 36,
                   width: 410,
                   child: Align(
                     alignment: Alignment.centerRight,
                     child: Text("Forgot password?",style: TextStyle(color: Color(0xFF139F25),fontSize: 12,fontFamily: "Regular"),
                     ),
                   ),
                 ),
               ),

                SizedBox(height: 16),

                Center(
                  child: CustomButton(
                    alignment: Alignment.center,
                    height: 48,
                    width: 335,
                    backgroundColor: Color(0xFF139F25),
                    borderRadius: BorderRadius.circular(26),
                    text: "Sign In",
                    color: Color(0xFFFFFFFF),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    textAlign:TextAlign.center,

                  ),
                ),

                SizedBox(height: 12),


                   SizedBox(
                    height: 16,
                    width: 410,
                    child: Text("or",style: TextStyle(color: Color(0xFF3A3A3A),fontSize: 14,fontFamily: "Regular"),
                      textAlign: TextAlign.center,
                    ),
                  ),

                SizedBox(height: 12),

               Center(
                 child: Container(
                   height: 48,
                   width: 335,
                   decoration: BoxDecoration(
                     color: Color(0xFFFFFFFF),
                     borderRadius: BorderRadius.circular(26),
                     border: Border.all(
                       color: Color(0xFFD7D7D7),
                       width: 1,
                     ),
                   ),

                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Image(image: AssetImage("assets/images/google.png"),
                         height: 24,
                         width: 24,
                         fit: BoxFit.cover,
                       ),
                       SizedBox(width: 16),
                       Text("Continue with Google",style: TextStyle(color: Color(0xFF333333),fontSize: 16,fontFamily: "Medium"),
                       ),


                     ],
                   ),
                 ),
               ),

                 SizedBox(height: 24),

                 Center(
                   child: Padding(padding: EdgeInsets.only(left: 20,right: 20),
                     child: SizedBox(
                       height: 14,
                       width: 245,
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Text("Don’t have an account? ",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                           ),
                           SizedBox(width: 5),
                           Text("Create Account",style: TextStyle(color: Color(0xFF139F25),fontSize: 12,fontWeight: FontWeight.bold),
                           ),
                           SizedBox(height: 35),
                         ],
                       ),
                     ),
                   ),
                 ),
              ],
            ),
        ),
      ),
    );
  }
}
