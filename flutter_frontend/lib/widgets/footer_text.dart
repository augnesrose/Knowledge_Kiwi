import 'package:flutter/material.dart';
import 'package:flutter_frontend/colors/colors.dart';

class FooterText extends StatelessWidget {
  final String text;
  const FooterText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal:12),
      child: Text(
        text,
        style: TextStyle(
          color: RequiredColors.textGrey,
          fontSize: 14,
        ),
      ),
    );
      
  }
}