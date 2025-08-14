import 'package:flutter/material.dart';
import 'package:flutter_frontend/colors/colors.dart';
import 'package:flutter_frontend/widgets/side_bar_row.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';



class SideNavBar extends StatefulWidget {
  const SideNavBar({super.key});

  @override
  State<SideNavBar> createState() => _SideNavBarState();
}

class _SideNavBarState extends State<SideNavBar> {
  bool isCollapsed = true;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: isCollapsed ? 64 : 200,
      color: RequiredColors.sideNav,
      child: Column(
        children: [
          SizedBox(height:17),
          Container(
            child: Icon(
              Icons.auto_awesome_mosaic,
              size: isCollapsed ? 30:60,
              color: RequiredColors.whiteColor,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:isCollapsed ? CrossAxisAlignment.center : CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height:34,
                ),
                SideNavRow(isCollapsed: isCollapsed, text: "Home", icon: Icons.add),
                SideNavRow(isCollapsed: isCollapsed, text: "Search", icon: Icons.search),
                SideNavRow(isCollapsed: isCollapsed, text: "Spaces", icon: Icons.language_outlined),
                SideNavRow(isCollapsed: isCollapsed, text: "Discover", icon: Icons.auto_awesome),
                SideNavRow(isCollapsed: isCollapsed, text: "Library", icon: Icons.cloud_outlined),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    setState(
                      (){
                        isCollapsed = !isCollapsed;
                      }
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 14,horizontal: 10),
                    child: isCollapsed ?
                    Icon(
                      Icons.keyboard_arrow_right,
                      size: 22,
                      color: RequiredColors.iconGrey,
                    ):
                    Icon(
                      Icons.keyboard_arrow_left,
                      size: 22,
                      color: RequiredColors.iconGrey,
                    ),
                  ),
                ),
                
              ],
            ),
          ),
          SizedBox(
                  height: 17,
                ),
        ],
      ),
    );
  }
}