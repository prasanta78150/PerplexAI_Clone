import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Theme/colors.dart';

class side_bar_button extends StatelessWidget {
  final bool isColapsed;
  final IconData icon;
  final String text;

  const side_bar_button({super.key, required this.isColapsed, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment:isColapsed ? MainAxisAlignment.center :MainAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical :14 , horizontal: 15),
          child: Icon(
            icon,
            color: AppColors.iconGrey,
            size: 24,
          ),
        ),
        isColapsed ? const SizedBox(): Text(text, style:TextStyle(fontSize: 20 , fontWeight: FontWeight.bold),)
      ],
    );
  }
}
