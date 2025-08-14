import 'package:flutter/material.dart';
import 'package:flutter_frontend/colors/colors.dart';
import 'package:flutter_frontend/pages/chat_page.dart';
import 'package:flutter_frontend/services/chat_web_service.dart';

class SearchEnterButton extends StatefulWidget {
   final TextEditingController controller;

  const SearchEnterButton({super.key, required this.controller});

  @override
  State<SearchEnterButton> createState() => _SearchEnterButtonState();
}

class _SearchEnterButtonState extends State<SearchEnterButton> {
  bool isHovered=false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event){
        setState(() {
          isHovered=true;
        });
      },
      onExit: (event) {
        setState(() {
          isHovered = false;
        });
      },
      child: GestureDetector(
        onTap: () {
          final query = widget.controller.text.trim();
          ChatWebService().chat(query);
          Navigator.of(context).push(MaterialPageRoute(builder:(context)=>ChatPage(question:query)));
        },
        child: Container(
          padding: EdgeInsets.all(9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            color: isHovered ? RequiredColors.whiteColor:RequiredColors.submitButton
          ),
          child: Icon(
            Icons.arrow_forward,
            size: 16,
            color:RequiredColors.background,
          ),
        ),
      ),
    );
  }
}