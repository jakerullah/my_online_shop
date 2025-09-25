import 'package:flutter/material.dart';

class CostomButtom extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const CostomButtom({super.key, required this.onPressed, required this.text});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF2196F3),
        foregroundColor: Colors.white,
        //side: const BorderSide(color: Colors.white),
        padding: const EdgeInsets.symmetric(vertical: 5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(text, style: TextStyle(fontSize: 18.0)),
    );
  }
}
