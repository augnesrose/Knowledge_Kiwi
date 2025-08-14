import 'package:flutter/material.dart';
import 'package:flutter_frontend/colors/colors.dart';
import 'package:flutter_frontend/widgets/search_bar_button.dart';
import 'package:flutter_frontend/widgets/search_enter_button.dart';
class SearchField extends StatefulWidget {
  const SearchField({super.key});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  final queryController = TextEditingController();
  @override
  void dispose() {
    super.dispose();
    queryController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      width : 700,
      decoration: BoxDecoration(
        color: RequiredColors.searchBar,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: RequiredColors.searchBarBorder,
          width: 1.5
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: queryController,
              decoration: InputDecoration(
                hintText: 'Search anything...',
                hintStyle: TextStyle(
                  color:RequiredColors.textGrey,
                  fontSize: 16,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                SearchBarButton(icon: Icons.auto_awesome_outlined,text: "Focus",),
                const SizedBox(width:10),
                SearchBarButton(icon: Icons.add_circle_outline_sharp,text:"Attach",),
                const Spacer(),
                SearchEnterButton(controller: queryController,),
            
              ],
            ),
          )
        ],
      ),
    );
  }
}