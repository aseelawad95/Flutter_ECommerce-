import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return PhysicalModel(
      color: Colors.white,
      elevation: 7,
      shadowColor: Colors.black.withOpacity(0.4),
      borderRadius: BorderRadius.circular(15),
      child: TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          hintText: "Search...",
          fillColor: Colors.white,
          filled: true,
          prefixIcon: const Icon(CupertinoIcons.search),
        ),
      ),
    );
  }
}