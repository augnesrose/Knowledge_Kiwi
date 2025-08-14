import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_frontend/colors/colors.dart';
import 'package:flutter_frontend/widgets/answer_section.dart';
import 'package:flutter_frontend/widgets/side_bar.dart';
import 'package:flutter_frontend/widgets/sources.dart';

class ChatPage extends StatelessWidget {
  final String question;
  const ChatPage({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          kIsWeb ? SideNavBar():SizedBox(),
          kIsWeb ? SizedBox(width: 100) :SizedBox(),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      question,
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height:24),
                    Sources(),
                    SizedBox(height:24),
                    AnswerSection()
                  ],
                ),
              ),
            ),
          ),
          kIsWeb ? Placeholder(
            strokeWidth: 0,
            color: RequiredColors.background,
          ) : SizedBox()
        ],
      ),
    );
  }
}
