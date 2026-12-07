import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  const CustomTextfield({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.keyboardType,
    this.maxLine,
    this.maxLength,
    this.onChange,
    this.validate,
    this.obscureText = false,
  });

  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int? maxLine;
  final int? maxLength;
  final ValueChanged<String>? onChange;
  final String? Function(String?)? validate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),

      child: TextFormField(
        controller: controller,
        maxLength: maxLength,
        maxLines: obscureText ? 1 : (maxLine ?? 1),
        obscureText: obscureText,
        validator: validate,
        onChanged: onChange,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
