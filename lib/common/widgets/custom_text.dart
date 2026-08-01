import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key, required this.text, this.color, this.fontSize, this.fontWeight, this.onTap, this.maxLines, this.overflow});
 final String text;
 final Color? color;
 final double? fontSize;
  final FontWeight? fontWeight;
  final Function()? onTap;
  final int? maxLines;
  final TextOverflow? overflow;



  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap ,
      child: Text(
       maxLines: maxLines, 
        overflow: overflow ?? TextOverflow.clip,
        textScaler: TextScaler.linear(1.0),
       text,
       style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        decoration: TextDecoration.none
       ),
      ),
    );
  }
}