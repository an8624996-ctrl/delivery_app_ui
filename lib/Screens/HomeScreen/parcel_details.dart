
import 'package:delivery_project/Utills/AppImage/app_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../AppRoute/app_route.dart';



class ParcelDetails extends StatefulWidget {
  const ParcelDetails({super.key});

  @override
  State<ParcelDetails> createState() => _ParcelDetailsState();
}

class _ParcelDetailsState extends State<ParcelDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      appBar: AppBar(

        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("Parcel Details",style: TextStyle(color: Color(0xFF333333),fontSize: 16,fontWeight: FontWeight.bold),
        ),

        centerTitle: true,

      ),

      body: SingleChildScrollView(

        child:  Padding(

          padding: EdgeInsets.only(left: 20),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text("Receivers Name",style: TextStyle(color: Color(0xFF333333),fontSize: 14,fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: TextField(
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    labelText: "Enter Receivers name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16),

              Text("Contact Number",style: TextStyle(color: Color(0xFF333333),fontSize: 14,fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: TextField(
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: "Enter contact Number",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),


              SizedBox(height: 16),

              Text("Additional Instruction",style: TextStyle(color: Color(0xFF333333),fontSize: 14,fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: TextField(
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    labelText: "Giver Additional Instruction ",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16),

              Text("Parcel Type",style: TextStyle(color: Color(0xFF333333),fontSize: 14,fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: TextField(
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    labelText: "",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),

                    suffixIcon: GestureDetector(
                      onTap: (){
                        Get.toNamed(AppRoute.detailsScreen);
                      },
                      child:Image.asset(
                        AppImage.drop,
                        height: 24,
                        width: 24,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16),

              Text("Parcel Value",style: TextStyle(color: Color(0xFF333333),fontSize: 14,fontWeight: FontWeight.bold),
              ),


              SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Give product value amount ",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16),

              Text("Parcel Weight",style: TextStyle(color: Color(0xFF333333),fontSize: 14,fontWeight: FontWeight.bold),
              ),

              Container(

                height: 40,
                width: 330,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(0),
                ),

                child: Image.asset(
                  AppImage.dot,
                  height: 40,
                  width: 330,

                ),


              ),

              SizedBox(height: 18),

              Text("Select Ride",style: TextStyle(color: Color(0xFF333333),fontSize: 14,fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 13),

              Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Row(

                    mainAxisAlignment: MainAxisAlignment.start,

                    children: [

                      Container(

                        height: 98,
                        width: 98,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(2),
                        ),

                        child: Image.asset(
                          AppImage.bike,
                          height: 98,
                          width: 98,
                        ),
                      ),

                      SizedBox(width: 20),

                      Image.asset(
                        AppImage.car,
                        height: 98,
                        width: 98,
                      ),



                    ],
                  ),

                  SizedBox(height: 31),

                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoute.summeryScreen);
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 48,
                        width: 335,
                        decoration: BoxDecoration(
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0xFFF5F5F5),
                              offset: Offset(0, 10),
                              blurRadius: 20,
                            ),
                          ],
                          color: Color(0xFF139F25),
                          borderRadius: BorderRadius.circular(26),
                        ),
                        child: const Text(
                          "Continue",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}


