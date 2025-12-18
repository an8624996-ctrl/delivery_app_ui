import 'package:delivery_project/Utills/AppImage/app_image.dart';
import 'package:flutter/material.dart';

import '../../Widget/CustomWidget/custom_button.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final List<Map<String, String>> newData = [
    {
      "Image": AppImage.food1,
      "Name": "Homemade food",
      "Des": "Home-cooked meals",
    },
    {
      "Image": AppImage.cloth,
      "Name": "Clothes",
      "Des": "Folded or packed securely.",
    },
    {
      "Image": AppImage.document,
      "Name": "Documents",
      "Des": "No Passport or bank cheques",
    },
    {
      "Image": AppImage.gift,
      "Name": "Gifts",
      "Des": "Flowers, cards, chocolates, and others",
    },
    {
      "Image": AppImage.food1,
      "Name": "Cosmetics",
      "Des": "Makeup, skincare, or hygiene products.",
    },
    {
      "Image": AppImage.medicine,
      "Name": "Medicine",
      "Des": "Prescription or over the counter medicines",
    },
    {
      "Image": AppImage.name,
      "Name": "Accessories",
      "Des": "Watches, jewelry, bags, shoes etc,",
    },
    {
      "Image": AppImage.imo,
      "Name": "Electronics",
      "Des": "Stationery, small tools, or household items",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Padding(padding: EdgeInsets.only(right: 20),
            child: Icon(Icons.close,
              size: 20,
            ),
          ),

        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  itemCount: newData.length,
                  separatorBuilder: (context, index) =>
                  const SizedBox(height: 15),
                  itemBuilder: (context, index) {
                    return Container(
                      height: 74,
                      width: 335,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0xFFD7D7D7),
                          width: 1,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        child: Row(
                          children: [
                            Image.asset(
                              newData[index]["Image"]!,
                              height: 50,
                              width: 50,
                            ),
                            const SizedBox(width: 8),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  newData[index]["Name"]!,
                                  style: const TextStyle(
                                    color: Color(0xFF1E1E1E),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  newData[index]["Des"]!,
                                  style: const TextStyle(
                                    color: Color(0xFF757575),
                                    fontSize: 12,
                                    fontFamily: "Regular",
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
              CustomButton(
                alignment: Alignment.center,
                height: 48,
                width: double.infinity,
                backgroundColor: const Color(0xFF139F25),
                borderRadius: BorderRadius.circular(26),
                text: "Continue",
                color: const Color(0xFFFFFFFF),
                fontSize: 16,
                fontWeight: FontWeight.bold,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
