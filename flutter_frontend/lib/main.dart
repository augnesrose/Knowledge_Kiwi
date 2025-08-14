import 'package:flutter/material.dart';
import 'package:flutter_frontend/pages/chat_page.dart';
//import 'package:flutter_frontend/pages/home.dart';
import 'package:flutter_frontend/colors/colors.dart';
import 'package:flutter_frontend/pages/home.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: RequiredColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: RequiredColors.submitButton),
        textTheme: GoogleFonts.interTextTheme(
          ThemeData.dark().textTheme.copyWith(
            bodyMedium: TextStyle(
              fontSize: 15,
              color: Colors.white
            )
          ),
        )

      ),
      debugShowCheckedModeBanner: false,
      home:Home()
    );
  }
}

