


import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {

  final double?height;
  final double?width;
  final Color?backgroundColor;
  final Color?color;
  final BorderRadius?borderRadius;
  final String?text;
  final double?fontSize;
  final FontWeight?fontWeight;
  final Widget?child;
  final TextAlign?textAlign;
  final Alignment?alignment;
  final double?borderWidth;



  CustomButton({super.key,this.height, this.width, this.backgroundColor, this.color, this.borderRadius, this.text, this.fontSize, this.fontWeight, this.child, this.textAlign,this.alignment, this.borderWidth});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: borderRadius,
        border: Border.all(
          color: Color(0xFF139F25),
          width: borderWidth??1.0,
        ),
      ),

      child:child??
      Text(
        text??"",
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: fontWeight,
        ),
        textAlign: textAlign,

      ),
    );
  }
}
