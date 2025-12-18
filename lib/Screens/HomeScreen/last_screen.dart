
import 'package:delivery_project/Utills/AppImage/app_image.dart';
import 'package:flutter/material.dart';

class LastScreen extends StatefulWidget {
  const LastScreen({super.key});

  @override
  State<LastScreen> createState() => _LastScreenState();
}

class _LastScreenState extends State<LastScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Rider",style: TextStyle(color: Color(0xFF333333),fontSize: 16,fontWeight: FontWeight.bold),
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
            SizedBox(height: 16),
            Container(
              height: 34,
              width: 375,
              child: Image.asset(
                AppImage.love,
              ),
            ),
            SizedBox(height: 15),
            Container(
              //padding: EdgeInsets.symmetric(horizontal: 15),
              alignment: Alignment.centerLeft,
              height: 30,
              width: 251,
              child: Text("Rider is arriving in 10 min",style: TextStyle(color: Color(0xFF333333),fontSize: 20,fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 16),
            Container(
              height: 102,
              width: 410,
              child: Image.asset(
                AppImage.all,
              ),
            ),
            SizedBox(height: 16),
            Center(
              child: Container(
                height: 48,
                width: 337,
                decoration: BoxDecoration(
                  color: Color(0xFF139F25),
                  borderRadius: BorderRadius.circular(36),
                ),
                  child: Row(
                   // crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppImage.late,
                        height: 24,
                        width: 24,
                      ),
                      SizedBox(width: 15),
                      Text("Call Rider",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16),
                      ),
                    ],
                  ),
              ),
            ),

            SizedBox(height: 16),
            Center(
              child: Container(
                alignment: Alignment.center,
                height: 48,
                width: 337,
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
          ],
        ),
      ),
    );
  }
}
