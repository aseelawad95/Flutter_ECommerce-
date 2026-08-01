import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({super.key, required this.text, this.onTap, this.width, this.color, this.textColor});
   final String text;
   final Function()? onTap;
   final double? width;
   final Color? color;
   final Color? textColor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: width,
        decoration: BoxDecoration(
          color:color?? Colors.blueAccent,
          borderRadius: BorderRadius.circular(15),
        ),
        alignment: Alignment.centerRight,
        child: Center(
          child: CustomText(
            text: text,
            color:textColor?? Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
