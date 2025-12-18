

import 'package:delivery_project/Utills/AppIcon/app_icon.dart';
import 'package:delivery_project/Utills/AppImage/app_image.dart';
import 'package:delivery_project/Widget/CustomWidget/custom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../AppRoute/app_route.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final PageController controller = PageController();

  int selectIndex = 0;
  final List<Map<String,String>>newSlide=[

    {"Image" : AppImage.slide},
    {"Image" : AppImage.slide},
    {"Image" : AppImage.slide},
    {"Image" : AppImage.slide},

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Padding(
          padding: EdgeInsets.only(right: 20),
            child: SvgPicture.asset(
              AppIcon.notificationIcon,
              height: 24,
              width: 24,
            ),
           ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Padding(
                    padding: EdgeInsets.only(left: 21),
                  child: CircleAvatar(
                    child: Image.asset(
                      AppImage.person,
                      height: 48,
                      width: 48,
                    )
                  ),
                ),

                SizedBox(width: 12),
                Column(
                  children: [
                    Text("Hi, Sazzad",style: TextStyle(color: Color(0xFF000000),fontSize: 16,fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 2),
                    Row(
                      children: [
                        Image.asset(
                          AppImage.map,
                        ),

                        SizedBox(width: 2),
                        Text("Riyadh ,Saudi Arabia",
                          style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),

                        ),

                        SizedBox(width: 1),
                        Image.asset(
                          AppImage.down,
                          height: 16,
                          width: 16,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 20),

            Container(
              margin: EdgeInsets.only(left: 20,right: 20),
              height: 133,
              width: 410,
              decoration: BoxDecoration(
                color: Color(0xFF139F25),
                borderRadius: BorderRadius.circular(9),
              ),

              child: Column(
                children: [
                  SizedBox(
                    height: 16,
                  ),
                  Text("Track your Parcel",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text("Please enter your order ind",style: TextStyle(color: Color(0xFFFFFFFF),fontSize: 14,fontFamily: "Regular"),
                  ),
                  SizedBox(height: 12),
                  Container(
                    height: 40,
                    width: 303,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Order id",style: TextStyle(color: Color(0xFF646464),fontSize: 12,fontWeight: FontWeight.bold),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(right: 16.0),
                              child: Image.asset(
                                AppImage.search,
                                height: 28,
                                width: 28,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 260,
              width: 410,
              child: PageView.builder(
                controller: controller,
                  scrollDirection: Axis.horizontal,
                  physics: BouncingScrollPhysics(),
                  onPageChanged: (index){
                  setState(() {
                    selectIndex=index;
                  });
                  },
                  itemCount: newSlide.length,
                  itemBuilder: (context,index){
                  return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 0),
                    child: Image.asset(
                      newSlide[index]["Image"]!,
                      fit: BoxFit.contain,
                      alignment: Alignment.centerLeft,
                    ),
                  );
                  }),
            ),

            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.only(left: 20,right: 20),
              height: 60,
              width: 410,
              decoration: BoxDecoration(
                color: Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Color(0xFF139F25),
                  width: 1,
                ),
              ),
              child: Row(
                children: [

                  Padding(
                    padding: const EdgeInsets.only(left: 18.0),
                    child: Image.asset(AppImage.box,
                      height: 32,
                      width: 32,
                    ),
                  ),
                  SizedBox(width: 10),
                  GestureDetector(
                    onTap: (){
                      Get.toNamed(AppRoute.chooseScreen);
                    },
                    child:Text("Create New Shipment",style: TextStyle(color: Color(0xFF333333),fontSize: 14,fontWeight: FontWeight.bold),
                    ),
                  )

                ],
              ),
            ),

            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text("Recent",
                style: TextStyle(color: Color(0xFF333333),fontSize: 16,fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 12),
            Container(
              margin: EdgeInsets.only(left: 16),
              height: 86,
              width: 410,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.grey,
                  width: 1,
                ),
                boxShadow: const[
                  BoxShadow(
                    color: Colors.black12,
                    offset: Offset(0, 4),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(padding: EdgeInsets.only(left: 10),
                        child: Image.asset(
                          AppImage.third,
                          height: 50,
                          width: 50,
                          alignment: Alignment.centerLeft,
                        ),
                      ),
                      SizedBox(width: 12),
                      Column(
                        children: [
                          Text("Robert Downy",style: TextStyle(color: Color(0xFF1E1E1E),fontSize: 12,fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text("D.I Panjaitan Street, Purwokerto City",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontWeight: FontWeight.normal),
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(
                                AppImage.end,
                                height: 16,
                                width: 16,
                              ),
                              Text("10 April 2025 , 10:30 am",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                              ),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 12),

            Container(
              margin: EdgeInsets.only(left: 16),
              height: 86,
              width: 410,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.grey,
                  width: 1,
                ),
                boxShadow: const[
                  BoxShadow(
                    color: Colors.black12,
                    offset: Offset(0, 4),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(padding: EdgeInsets.only(left: 10),
                        child: Image.asset(
                          AppImage.third,
                          height: 50,
                          width: 50,
                          alignment: Alignment.centerLeft,
                        ),
                      ),
                      SizedBox(width: 12),
                      Column(
                        children: [
                          Text("Robert Downy",style: TextStyle(color: Color(0xFF1E1E1E),fontSize: 12,fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text("D.I Panjaitan Street, Purwokerto City",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontWeight: FontWeight.normal),
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(
                                AppImage.end,
                                height: 16,
                                width: 16,
                              ),
                              Text("10 April 2025 , 10:30 am",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                              ),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: CustomNav(selectIndex: 0),
    );
  }
}







