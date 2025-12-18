
import 'package:delivery_project/Widget/CustomWidget/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../AppRoute/app_route.dart';

class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {

  final PageController controller = PageController();
  int currentPage=0;

  final List<Map<String,String>> item=[

    {

      "Title" : "Welcome to [App Name],",
      "Des" : "Your go-to solution for fast, reliable parcel delivery. Whether you're sending or receiving, we make it easy and quick.",
      "Image" : "assets/images/image.png",

    },

    {

      "Title" : "Fast Deliveries, Anytime",
      "Des" : "Need a quick delivery? Simply book a ride, and we’ll take care of the rest. Trust us to get your parcels to their destination, safely and on time.",
      "Image" : "assets/images/food.png",


    },

    {

      "Title" : "Ready to Deliver?",
      "Des" : "Need a quick delivery? Simply book a ride, and we’ll take care of the rest. Trust us to get your parcels to their destination, safely and on time.",
      "Image" : "assets/images/image.png",

    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      body: Column(

        children: [

          Expanded(


              child: PageView.builder(

                controller: controller,
                  onPageChanged: (index){

                  setState(() {

                    currentPage=index;

                  });

                  },
                  itemCount: item.length,

                  itemBuilder: (context,index){

                  return

                    Center(

                      child: SingleChildScrollView(


                        child: Column(

                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Image.asset(

                              item[index]["Image"]!,
                              height: 264,
                              width: 375,
                              fit: BoxFit.cover,

                            ),

                            SizedBox(height: 48),

                            Text(

                              item[index]["Title"]!,
                              style: TextStyle(color: Color(0xFF139F25),fontSize: 24,fontWeight: FontWeight.bold),

                            ),


                            SizedBox(height: 16),

                            Container(
                              height: 54,
                              width: 299,
                              child: Text(
                                item[index]["Des"]!,
                                style: TextStyle(color: Color(0xFF000000),fontSize: 12,fontWeight: FontWeight.normal),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,

                              ),
                            ),


                            SizedBox(height: 45),

                            Row(

                              mainAxisAlignment: MainAxisAlignment.center,

                              children: [

                                ...List.generate(

                                  item.length,
                                      (dotIndex) => buildDot(dotIndex),
                                ),
                              ],
                            ),

                            SizedBox(height: 25),

                           GestureDetector(
                             onTap: (){
                               Get.toNamed(AppRoute.createScreen);
                             },
                             child:CustomButton(
                               alignment: Alignment.center,
                               height: 52,
                               width: 295,
                               backgroundColor: Color(0xFF139F25),
                               borderRadius: BorderRadius.circular(26),
                               text: "Sign Up",
                               color: Color(0xFFFFFFFF),
                               fontSize: 16,
                               fontWeight: FontWeight.bold,
                               textAlign:TextAlign.center,

                             ),
                           ),

                            SizedBox(height: 20),


                            GestureDetector(
                              onTap: (){
                                Get.toNamed(AppRoute.loginScreen);
                              },

                              child:CustomButton(
                                alignment: Alignment.center,
                                height: 52,
                                width: 295,
                                backgroundColor: Color(0xFFFFFFFF),
                                borderRadius: BorderRadius.circular(26),
                                text: "Sign In",
                                color: Color(0xFF333333),
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                textAlign:TextAlign.center,


                              ),
                            ),




                            SizedBox(height: 35),

                            Image(image: AssetImage("assets/images/line.png"),

                            ),
                          ],
                        ),
                      )
                    );
                },
                ),
          ),
        ],
      ),
    );
  }

  AnimatedContainer buildDot(int dotIndex) {


    return AnimatedContainer(

        duration: Duration(seconds: 1),
      height: 12,
      width: 12,
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: currentPage==dotIndex?Color(0xFF272727):Color(0xFFD7D7D7),
        shape: BoxShape.circle
      ),
    );
  }
}
