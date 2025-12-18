
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Widget/CustomWidget/custom_button.dart';
import '../../AppRoute/app_route.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  int selectIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal:20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             SizedBox(height: 60),
              Center(
                child: Column(
                  children: [
                    Text("Create Your Account",style: TextStyle(color: Color(0xFF139F25),fontSize: 24,fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 16),
                   Container(
                     height: 54,
                     width: 273,
                     child: Text("Join us to explore top Canadian-made products, exclusive deals, and great rewards",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                       maxLines: 2,
                       overflow: TextOverflow.ellipsis,
                       textAlign: TextAlign.center,
                   ),
                   ),

                    SizedBox(height: 9),
                    Text("Select your role",
                      style: TextStyle(color: Color(0xFF757575),
                          fontSize:16,
                          fontFamily: "Regular"),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        GestureDetector(
                          onTap: (){
                            setState(() {

                              selectIndex=0;

                            });

                          },
                          child:
                          Container(
                            alignment: Alignment.center,
                            height: 48,
                            width: 141,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xFF139F25),
                                width: 1,
                              ),
                              color:selectIndex==0?Color(0xFF139F25):Color(0xFFFFFFFF),
                              borderRadius: BorderRadius.circular(6),
                              boxShadow: const[
                                BoxShadow(
                                  color:Color(0xFF99ABC6),
                                  offset: Offset(0, 4),
                                  blurRadius: 62,
                                ),
                              ],
                            ),
                            child: Text("User",
                              style: TextStyle(color:selectIndex==0?Color(0xFFFFFFFF):Color(0xFF000000),
                                  fontSize: 14,
                                  fontFamily: "Medium"),

                              textAlign: TextAlign.center,
                            ),
                          ),


                        ),


                        SizedBox(width: 20),

                        GestureDetector(
                          onTap: (){
                            setState(() {
                              selectIndex=1;
                            });
                          },
                          child:
                          Container(
                            alignment: Alignment.center,
                            height: 48,
                            width: 140,
                            decoration: BoxDecoration(
                              color:selectIndex==1?Color(0xFF139F25):Color(0xFFFFFFFF),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: Color(0xFF139F25),
                                width: 1,
                              ),
                              boxShadow: const[
                                BoxShadow(
                                  color: Color(0xFF99ABC6),
                                  offset: Offset(0, 4),
                                  blurRadius: 62,
                                ),
                              ],
                            ),
                            child: Text("Rider",
                              style: TextStyle(color:selectIndex==1?Color(0xFFFFFFFF):Color(0xFF000000),
                                  fontSize: 14,
                                  fontFamily: "Medium"),

                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 23),

                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Full Name",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),


                    SizedBox(height: 8),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        height: 48,
                        child: TextField(
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: "Enter your full name",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Email",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    SizedBox(height: 8),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        height: 48,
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
                    ),

                    SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Phone",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        height: 48,
                        //width: 335,
                        child:Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: Colors.black38,
                              width: 1
                            ),
                            borderRadius: BorderRadius.circular(10)
                          ),
                          child:
                          TextField(
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              hintText: "Enter your phone number",
                              hintStyle: TextStyle(
                                color: Color(0xFF989898),
                                fontSize: 14,
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: Color(0xFFD0D0D0)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide:BorderSide(color: Colors.grey),
                              ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                child: Image.asset(
                                  "assets/images/flag.png",
                                  height: 24,
                                  width: 24,
                                ),
                              ),
                              prefixIconConstraints: BoxConstraints(
                                minWidth: 40,
                                minHeight: 24,
                              ),
                            ),
                          ),

                        ),
                      ),
                    ),

                    SizedBox(height: 16),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Password",
                        style: TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ),


                    SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          height: 48,
                          width:400,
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


                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Confirm Password",
                        style: TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ),

                    SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          height: 48,
                          width: 400,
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

                    SizedBox(height: 15),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Image(image: AssetImage("assets/images/frame.png"),

                      ),
                    ),

                    SizedBox(height: 19),

                    Center(
                      child: GestureDetector(
                        onTap: (){
                          Get.toNamed(AppRoute.otpScreen);
                        },

                        child:Align(
                          alignment: Alignment.center,
                          child:
                          CustomButton(
                            alignment: Alignment.center,
                            height: 48,
                            width: 335,
                            backgroundColor: Color(0xFF139F25),
                            borderRadius: BorderRadius.circular(26),
                            text: "Continue",
                            color: Color(0xFFFFFFFF),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            textAlign:TextAlign.center,

                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 12),

                    Align(
                      alignment: Alignment.center,
                      child:
                      SizedBox(
                        height: 16,
                        width: 335,
                        child: Text("or",style: TextStyle(color: Color(0xFF3A3A3A),fontSize: 14,fontFamily: "Regular"),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),

                    SizedBox(height: 12),

                    Align(
                      alignment: Alignment.center,
                      child:
                      Container(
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

                    SizedBox(height: 19),

                    Align(
                      alignment: Alignment.center,
                      child:  Padding(padding: EdgeInsets.only(left: 20,right: 20),
                        child: SizedBox(
                          height: 16,
                          width: 245,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Already have an account? ",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                              ),
                              SizedBox(width: 5),
                              Text("Sign in",style: TextStyle(color: Color(0xFF139F25),fontSize: 12,fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),



                    SizedBox(height: 29),

                Align(

                  alignment: Alignment.centerLeft,
                  child:Image(image: AssetImage("assets/images/line.png"),
                ),
                    ),

                    SizedBox(height: 60),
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

