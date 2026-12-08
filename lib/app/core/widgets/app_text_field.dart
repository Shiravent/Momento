import 'package:flutter/material.dart';
import 'package:momento/app/core/theme/app_colors.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.icon,
    this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.suffix,
  });

  final String label;
  final IconData icon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );

    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      style: TextStyle(color: c.text),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: c.subtext0),
        floatingLabelStyle: TextStyle(color: c.mauve),
        prefixIcon: Icon(icon, color: c.overlay1),
        suffixIcon: suffix,
        filled: true,
        fillColor: c.surface0,
        contentPadding: const EdgeInsets.all(16),
        enabledBorder: border(c.surface0),
        focusedBorder: border(c.mauve, 1.5),
        errorBorder: border(c.red),
        focusedErrorBorder: border(c.red, 1.5),
        errorStyle: TextStyle(color: c.red),
      ),
    );
  }
}
