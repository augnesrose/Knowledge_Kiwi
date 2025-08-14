import 'package:flutter/material.dart';
import 'package:flutter_frontend/widgets/footer_text.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.0),
      child: Wrap(
        alignment: WrapAlignment.center,
        children: [
          FooterText(text: "Pro"),
          FooterText(text: "Enterprise"),
          FooterText(text: "Store"),
          FooterText(text: "Blog"),
          FooterText(text: "Career"),
          FooterText(text: "English (English)"),
        ],
      ),
    );
  }
}