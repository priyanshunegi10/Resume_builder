import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final IconData? icon;
  final String label;
  final String hint;
  final TextEditingController controller;

  final int maxLines;

  const CustomTextField({
    super.key,
    this.icon,
    required this.label,
    required this.hint,
    required this.controller,

    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          hintText: hint,
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        ),
        maxLines: maxLines,
      ),
    );
  }
}
