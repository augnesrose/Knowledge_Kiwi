import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_frontend/widgets/side_bar.dart';
import 'package:flutter_frontend/widgets/home_ui.dart';
import 'package:flutter_frontend/widgets/footer.dart';
import 'package:flutter_frontend/services/chat_web_service.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
 
  @override
  void initState() {
    super.initState();
    ChatWebService().connect();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Row(
        children: [
          kIsWeb ? SideNavBar() :  SizedBox(),
          Expanded(
            child: Padding(
              padding:!kIsWeb ?const EdgeInsets.all(8.0) : EdgeInsets.zero,
              child: Column(
                children: [
                  Expanded(
                    child: HomeUI()
                    ),
                    
                  Footer()
                ],
              ),
            ),
          )
        ],
      ),
    );
    
  }
}