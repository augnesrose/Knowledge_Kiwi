import 'package:flutter/material.dart';
import 'package:flutter_frontend/colors/colors.dart';

class SearchBarButton extends StatefulWidget {
  final String text;
  final IconData icon;
  const SearchBarButton({super.key, required this.text, required this.icon});
  
  @override
  State<SearchBarButton> createState() => _SearchBarButtonState();
}

class _SearchBarButtonState extends State<SearchBarButton> {
  bool isHovered=false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) {
        setState(() {
          isHovered=true;
        });
      },
      onExit: (event) {
        setState((){
          isHovered=false;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical :4,horizontal:8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: isHovered ?RequiredColors.proButton : Colors.transparent
        ),
        child: Row(
          children: [
            Icon(widget.icon,
            size:20,
            color: RequiredColors.iconGrey ,
            ),
            const SizedBox(width:8),
            Text(widget.text,
              style: TextStyle(
                color: RequiredColors.textGrey,
              ),
            )
          ],
        ),
      ),
    );
  }
}