import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../Theme/colors.dart';
import '../widgets/answer_section.dart';
import '../widgets/side_bar.dart';
import '../widgets/sources_section.dart';

class ChatPage extends StatelessWidget {
  final String question;
  const ChatPage({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          kIsWeb ? SideBar() :SizedBox(),
          kIsWeb ? SizedBox(width: 100,) :SizedBox(),

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(question , style: TextStyle(
                      fontSize: 40, fontWeight: FontWeight.bold,
                    ),),
                
                    SizedBox(height: 24,),
                    //Sources
                    SourcesSection(),
                    //answer Section
                    AnswerSection(),
                
                  ],
                ),
              ),
            ),
          ),
         kIsWeb? Placeholder(
            strokeWidth: 0,
            color:Colors.transparent,
          ) : SizedBox()
        ],
      ),
    );
  }
}
