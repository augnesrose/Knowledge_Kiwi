import 'package:flutter/material.dart';
import 'package:flutter_frontend/colors/colors.dart';

class SideNavRow extends StatelessWidget {
  final bool isCollapsed;
  final String text;
  final IconData icon;
  const SideNavRow({super.key, required this.isCollapsed, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return  Row(
            mainAxisAlignment:isCollapsed ?  MainAxisAlignment.center : MainAxisAlignment.start ,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 14 ,horizontal: 10),
                      child: Icon(
                        icon,
                        size :22,
                        color: RequiredColors.iconGrey,
                      ),
                    ),
                    Expanded(
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: isCollapsed ? 0.0 : 1.0,
                        child:Visibility(
                          visible: !isCollapsed,
                          child: Text(text,
                          style: TextStyle(
                            color: RequiredColors.textGrey,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            ),
                            ),
                        ),
                      ),
                    )
                  ],
          ) ;
  }
}