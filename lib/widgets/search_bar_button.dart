import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Theme/colors.dart';

class search_bar_button extends StatefulWidget {
  final IconData icon;
  final String text;
  const search_bar_button({super.key, required this.icon, required this.text});

  @override
  State<search_bar_button> createState() => _search_bar_buttonState();
}

class _search_bar_buttonState extends State<search_bar_button> {
  bool isHovered=false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event){
        setState(() {
          isHovered = true;
        });
      },
      onExit: (event){
        setState(() {
          isHovered = false;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 7),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: isHovered ? AppColors.proButton:Colors.transparent,
        ),
        child: Row(
          children: [
            Icon(widget.icon, color:AppColors.iconGrey, size: 20,),
            SizedBox(width: 8,),
            Text(widget.text , style: TextStyle(color: AppColors.textGrey , ),)
          ],
        ),
      ),
    );
  }
}
