import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/core/constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({super.key,  this.hintText, required this.isPassword, required this.controller, this.label, this.icon});
final String? hintText;
final bool isPassword;
final String? label;
final IconData? icon;
final TextEditingController controller;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;
  @override
  void initState() {
    _obscureText = widget.isPassword;
    super.initState();
    
  }
  @override
  Widget build(BuildContext context) {
     return TextFormField(
      controller: widget.controller,
  cursorHeight: 20,
  cursorColor: Colors.black,
  validator: (v) {
   if(v == null || v.isEmpty){
    return "Please Fill ${widget.hintText}";
   }
   null;
   return null;
  },
  obscureText:_obscureText ,
  
  decoration: InputDecoration(
    prefixIcon:Icon( widget.icon),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: const BorderSide(color: Colors.transparent),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: const BorderSide(color: Colors.transparent),
    ),
    hintText: widget.hintText,
    labelText: widget.label,
    hintStyle: const TextStyle(color: Colors.black),
    fillColor: AppColors.primaryColor.withOpacity(0.1),
    filled: true,
    suffixIcon:  widget.isPassword
    ? GestureDetector(
        onTap: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
        child: Icon(
          _obscureText 
              ? CupertinoIcons.eye_slash  
              : CupertinoIcons.eye,        
          color: AppColors.textColor,
        ),
      )
    : null,
  ),
);

  }
}