
import 'package:flutter/material.dart';

class BottomScreen extends StatefulWidget {
  const BottomScreen({super.key});

  @override
  State<BottomScreen> createState() => _BottomScreenState();
}

class _BottomScreenState extends State<BottomScreen> {

  List<String>buttonList=["Home","Back","Person","Profile"];
  int indx = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.amberAccent,
        title: const Text("History",style: TextStyle(color:Colors.teal,fontSize: 20,fontWeight: FontWeight.bold),
      ),
      ),

      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 15),
        height: 74,
        width: 137,
        decoration: BoxDecoration(
          color: Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(0),
          boxShadow: const[
            BoxShadow(
              color: Color(0xFF000000),
              offset: Offset(0, 4),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
         children: List.generate(buttonList.length, (index){

           return GestureDetector(
             onTap: (){

               indx=index;
               setState(() {

               });
             },

             child:  Container(
               height: 44,
               width: 105,
               padding: EdgeInsets.symmetric(horizontal: 16,vertical: 15),
               decoration: BoxDecoration(
                 color:indx==index?Color(0xFF139F25):Colors.transparent,
                 borderRadius: BorderRadius.circular(8),
               ),
               child:Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Icon(Icons.home,
                     color:indx==index?Colors.white:Colors.black,
                     size: 20,
                   ),
                   SizedBox(width: 6),
                   Text("Home",
                     style: TextStyle(color:indx==index?Color(0xFFFFFFFF):Colors.black,
                         fontSize: 12,
                         fontWeight: FontWeight.bold),
                     textAlign: TextAlign.center,
                   ),
                 ],
               ),
             ),
           );
         },
         ),
        ),
      ),
    );
  }
}
