
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Utills/AppImage/app_image.dart';
import '../../Widget/CustomWidget/custom_button.dart';
import '../AppRoute/app_route.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Searching Rider",style: TextStyle(color: Color(0xFF333333),fontSize: 16,fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              height: 289,
              width: 410,
              child: Image.asset(
                AppImage.nice,
              ),
            ),
            SizedBox(height: 12),


            Container(
              height: 34,
              width: 375,
              child: Image.asset(
                AppImage.love,
                alignment: Alignment.center,
              ),
            ),

          


            //This is one of the first box


            SizedBox(height: 8),
            Container(
              height: 129,
              width: 410,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(11),
                border: Border.all(
                  color: Color(0xFFD7D7D7),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(padding: EdgeInsets.only(left: 12,top: 12),
                    child:
                    Text(
                      "Recipient Information",
                      style: TextStyle(
                        color: Color(0xFF333333),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.symmetric(horizontal: 12),
                        child:Image.asset(
                          AppImage.emma,
                          height: 16,
                          width: 16,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text("Emma Hardy",
                        style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Image.asset(
                          AppImage.call,
                          height: 16,
                          width: 16,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text("(555) 123-4567",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Image.asset(
                          AppImage.city,
                          height: 16,
                          width: 16,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text("Mangunsari Park, Purwokerto City",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                      ),
                    ],
                  ),
                ],
              ),
            ),



            SizedBox(height: 16),
            Container(
              height: 157,
              width: 410,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(11),
                border: Border.all(
                  color: Colors.grey,
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(padding: EdgeInsets.only(left: 12,top: 12),
                    child: Text("Parcel Details",style: TextStyle(color: Color(0xFF333333),fontSize: 14,fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.symmetric(horizontal: 12),
                        child:Image.asset(
                          AppImage.type,
                          height: 16,
                          width: 16,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text("Parcel Type: Gift",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Image.asset(
                          AppImage.dollar,
                          height: 16,
                          width: 16,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text("Parcel Value :  \$ 100",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Image.asset(
                          AppImage.distance,
                          height: 16,
                          width: 16,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text("Distance: 5 KM",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Image.asset(
                          AppImage.dollar,
                          height: 16,
                          width: 16,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text("Delivery Charge: \$10",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                      ),
                    ],
                  )
                ],
              ),
            ),

            SizedBox(height: 16),

               Center(
                 child: GestureDetector(
                   onTap: (){
                     Get.toNamed(AppRoute.confirmScreen);
                   },
                   child:Container(
                     alignment: Alignment.center,
                     height: 48,
                     width: 335,
                     decoration: BoxDecoration(
                         color: Colors.white,
                         borderRadius: BorderRadius.circular(26),
                         border: Border.all(
                           color: Color(0xFFE93330),
                           width: 1,
                         )
                     ),
                     child: Text(
                       "Cancel Request",
                       style: TextStyle(
                           color: Color(0xFFE93330),
                           fontSize: 16,
                           fontWeight: FontWeight.bold),
                       textAlign: TextAlign.center,
                     ),
                   ),
                 ),
               )
          ],
        ),

      ),
    );
  }
}
