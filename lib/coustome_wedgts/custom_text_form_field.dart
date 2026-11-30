import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  TextEditingController controller;
  IconData? sufix;
  IconData prifex;
  String labule;
  bool isPassword;

  CustomTextFormField({
    super.key,
    required this.controller,
    this.isPassword = false,
    required this.labule,
    required this.prifex,
    this.sufix,
  });

  @override
  Widget build(BuildContext context) {
    if (sufix == null) {
      return TextFormField(
        controller: controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please fill data";
          } else if (labule == "Name" && value.length < 3) {
            return "Name must be at least 3 characters";
          } else if (labule == "Email" && !value.contains("@gmail.com")) {
            return "Enter a valid Email";
          } else if (labule == "Password" && value.length < 8) {
            return "Password must be more than 8 characters";
          }
          return null;
        },
        obscureText: isPassword,

        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: .circular(20)),
          labelText: labule,
          prefixIcon: Icon(prifex),
        ),
      );
    } else {
      return TextFormField(
        controller: controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please fill data";
          } else if (labule == "Name" && value.length < 3) {
            return "Name must be at least 3 characters";
          } else if (labule == "Email" && !value.contains("@gmail.com")) {
            return "Enter a valid Email";
          } else if (labule == "Password" && value.length < 8) {
            return "Password must be more than 8 characters";
          }
          return null;
        },
        obscureText: isPassword,

        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: .circular(20)),
          labelText: labule,
          prefixIcon: Icon(prifex),
          suffixIcon: Icon(sufix),
        ),
      );
    }
  }
}
