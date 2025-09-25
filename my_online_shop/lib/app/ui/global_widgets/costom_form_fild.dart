import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CostomFormFild extends StatelessWidget {
  TextEditingController? controller;
  String? labelText;
  String? hintText;
  bool? obscureText;
  String? Function(String?)? validator;
  Widget? suffixIcon;
  Widget? prefixIcon;

  CostomFormFild({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.obscureText,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText ?? false,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.black54),
        prefixIcon: prefixIcon,
        prefixIconColor: Color(0xFF757575),
        suffixIcon: suffixIcon,
        suffixIconColor: Color(0xFF757575),

        filled: true,
        fillColor: Colors.grey[200],
        errorStyle: const TextStyle(color: Colors.red, fontSize: 16),
      ),
      cursorColor: Color(0xFF757575),
      validator: validator,
    );
  }
}
