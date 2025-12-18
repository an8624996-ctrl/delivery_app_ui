
import 'package:delivery_project/Utills/AppImage/app_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Widget/CustomWidget/custom_button.dart';
import '../AppRoute/app_route.dart';

class ChooseLocation extends StatefulWidget {
  const ChooseLocation({super.key});

  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Choose Location",style: TextStyle(color: Color(0xFF333333),fontSize: 16,fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21.0),
              child: SizedBox(
                height: 55,
                width: 410,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Image.asset(
                      AppImage.green,
                    ),
                    SizedBox(width: 8),
                    Column(
                      children: [
                        Text("Pick up location",style: TextStyle(color: Color(0xFF989898),fontSize: 12,fontWeight: FontWeight.normal),
                        ),
                        SizedBox(height: 4),
                        Text("Hatari Housing No.21, Wangon",style: TextStyle(color: Color(0xFF1E1E1E),fontSize: 14,fontFamily: "Regular"),
                        ),
                      ],
                    ),
                    Image.asset(
                      AppImage.drop,
                      height: 24,
                      width: 24,
                    ),
                  ],
                ),
              ),
            ),

            Padding(padding: EdgeInsets.symmetric(horizontal: 21.0),
              child:SizedBox(
                height: 55,
                width: 410,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Image.asset(
                      AppImage.place,
                    ),
                    SizedBox(width: 8),
                    Column(
                      children: [
                        Text("Destination",style: TextStyle(color: Color(0xFF989898),fontSize: 12,fontWeight: FontWeight.normal),
                        ),
                        SizedBox(height: 4),
                        Text("Mangunsari Park, Purwokerto",style: TextStyle(color: Color(0xFF1E1E1E),fontSize: 14,fontFamily: "Regular"),
                        ),
                      ],
                    ),
                    Image.asset(
                      AppImage.drop,
                      height: 24,
                      width: 24,
                    ),
                  ],
                ),
              ),


            ),

            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Image.asset(
                AppImage.map1,
                height: 289,
                width: 410,
              ),
            ),

            SizedBox(height: 20),

           Center(
             child: GestureDetector(
               onTap: (){
                 Get.toNamed(AppRoute.parcelDetails);
               },
               child: Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 20),
                 child: CustomButton(
                   alignment: Alignment.center,
                   height: 48,
                   width: 338,
                   backgroundColor: Color(0xFF139F25),
                   borderRadius: BorderRadius.circular(26),
                   text: "Confirm Location",
                   color: Color(0xFFFFFFFF),
                   fontSize: 16,
                   fontWeight: FontWeight.bold,
                   textAlign:TextAlign.center,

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





