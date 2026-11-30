
import 'package:flutter/material.dart';

class CustomInput extends StatelessWidget {
  final String hint;
  final IconData icon;
  final TextEditingController controller;

  final bool obscure;
  final Widget? suffix;
  final TextInputType? keyboardType;

  final Color red;
  final Color muted;
  final Color field;
  final Widget? prefix;

  const CustomInput({
    super.key,
    required this.hint,
    required this.icon,
    required this.controller,
    required this.red,
    required this.muted,
    required this.field,
    this.obscure = false,
    this.suffix,
    this.prefix,
    
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: TextField(
        controller: controller,
        obscureText: obscure,
        keyboardType: keyboardType,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
        ),
        cursorColor: red,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: muted,
            fontSize: 12,
          ),
          prefixIcon: Icon(
            icon,
            color: muted,
            size: 19,
          ),
          suffixIcon: suffix,
          filled: true,
          fillColor: field,
          contentPadding: EdgeInsets.zero,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: red),
          ),
        ),
      ),
    );
  }
}
