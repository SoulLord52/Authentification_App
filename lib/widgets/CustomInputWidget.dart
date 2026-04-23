import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomInputWidget extends StatelessWidget {
  const CustomInputWidget({super.key, required this.hintText, this.controller});
  final String hintText;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      cursorColor: Colors.green,
      cursorWidth: 5,
      cursorErrorColor: Colors.red,
      decoration: InputDecoration(
          hintText: hintText,
          hintStyle:
          GoogleFonts.monaSans(fontSize: 15, fontWeight: FontWeight.w400),
          fillColor: Colors.grey.shade300,
          filled: true,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none)),
    );
  }
}