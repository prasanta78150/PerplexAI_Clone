import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:perplexcity_fastapi_flutter/Pages/chat_page.dart';
import 'package:perplexcity_fastapi_flutter/Theme/colors.dart';
import 'package:perplexcity_fastapi_flutter/services/chat_web_service.dart';
import 'package:perplexcity_fastapi_flutter/widgets/search_bar_button.dart';

class search_section extends StatefulWidget {

  const search_section({super.key});

  @override
  State<search_section> createState() => _search_sectionState();
}

class _search_sectionState extends State<search_section> {
  final queryControler = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    queryControler.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset('assets/icons/perplexity-text.svg' , color: Colors.white,height: 45,),
        // Text("Where Knowledge Began" , style: GoogleFonts.ibmPlexMono(
        //   fontSize: 40,
        //   fontWeight: FontWeight.w400
        // ),),

        SizedBox(height: 35,),

        ClipRRect(
          // borderRadius: BorderRadius.circular(12),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX:15 , sigmaY:15),
            child: Container(
              width: 700,
              decoration: BoxDecoration(
                // color: AppColors.searchBar,
                borderRadius: BorderRadius.circular(8),
                color: Colors.black.withOpacity(0.45),
                border: Border.all(
                    color: Colors.white,
                  width: 0.1
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.20), // glow
                    // blurRadius: 30,
                    spreadRadius: 2,
                  ),
                ],

              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextField(
                      controller: queryControler,
                      decoration: InputDecoration(
                        hintText: "Search anything... ",
                        hintStyle: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 16
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(children: [
                      search_bar_button(icon: Icons.auto_awesome_outlined,text: "Focus",),
                      SizedBox(width: 20,),
                      search_bar_button(icon: Icons.add_circle_outline,text: "Attach",),
                      Spacer(),
                      GestureDetector(
                        onTap: (){
                          if(queryControler.text.trim().isEmpty){
                            return;
                          }
                          ChatWebService().chat(queryControler.text.trim());
                          Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (context) =>
                                ChatPage(
                                    question: queryControler.text.trim())
                            ),);
                        },
                        child: Container(
                          padding: EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: AppColors.submitButton,
                            borderRadius: BorderRadius.circular(40)
                          ),
                          child: Icon(
                            Icons.arrow_forward, color: AppColors.background, size: 20,
                          ),
                        ),
                      )
                    ],),
                  )
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
