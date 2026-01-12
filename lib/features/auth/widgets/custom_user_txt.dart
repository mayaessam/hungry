import 'package:flutter/material.dart';

class CustomUserTxt extends StatelessWidget {
  const CustomUserTxt({super.key,  required this.label,
    required this.controller, this.textInputType});
final TextEditingController controller;
final String label;
final TextInputType? textInputType;
  @override
  Widget build(BuildContext context) {
    return     TextField(
      keyboardType: TextInputType.number,
      controller: controller,
      cursorColor: Colors.white,
      style: TextStyle(
          color: Colors.white
      ),
      decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
              color: Colors.white
          ),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color:Colors.white),
              borderRadius: BorderRadius.circular(15)
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                  color: Colors.white
              )
          )

      ),
    );
  }
}
