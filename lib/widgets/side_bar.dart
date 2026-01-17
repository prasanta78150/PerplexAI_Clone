import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perplexcity_fastapi_flutter/Theme/colors.dart';
import 'package:perplexcity_fastapi_flutter/widgets/side_bar_button.dart';

class SideBar extends StatefulWidget {
  const SideBar({super.key});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  bool isColapsed =  true;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: kIsWeb ? (isColapsed ? 75 : 150) : 150,
      height: double.infinity,
      color: AppColors.sideNav,
      child: Column(
        children: [
          // Padding(
          //   padding: const EdgeInsets.only(top: 18.0),
          //   child: Icon(
          //     Icons.auto_awesome_mosaic,
          //     color: Colors.white,
          //     size: isColapsed ? 30 :40,
          //   ),
          // ),
          if(!kIsWeb)
            SizedBox(height: 50,),
          Padding(
            padding: const EdgeInsets.only(top: 18.0),
            child: SvgPicture.asset(
              'assets/icons/perplexity-logo.svg',
              width: isColapsed ?30 : 40,
              height: isColapsed ? 30 : 40,
            ),
          ),
          SizedBox(height: 25,),
          Expanded(
            child: Column(
              crossAxisAlignment: isColapsed ? CrossAxisAlignment.center : CrossAxisAlignment.start,
              children: [
            
                side_bar_button(isColapsed: kIsWeb? isColapsed : false, icon:  Icons.add, text: 'Home',),
            
                side_bar_button(isColapsed: kIsWeb? isColapsed : false, icon:  Icons.search, text: 'Search',),
            
                side_bar_button(isColapsed: kIsWeb? isColapsed : false, icon:  Icons.language, text: 'Spaces',),
            
                side_bar_button(isColapsed: kIsWeb? isColapsed : false, icon:  Icons.auto_awesome, text: 'Discover',),
            
                side_bar_button(isColapsed: kIsWeb? isColapsed : false, icon:  Icons.cloud_outlined, text: 'Library',),
                Spacer(),
              ],
            ),
          ),
         kIsWeb ? GestureDetector(
            onTap: (){
              setState(() {
                isColapsed = !isColapsed;
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 14 , horizontal: 20),
              child: Icon(
                isColapsed? Icons.arrow_right_outlined :Icons.arrow_left_outlined,
                color: AppColors.iconGrey,
                size: 34,
              ),
            ),
          ) : SizedBox(),
          SizedBox(height: 20,)
        ],
      ),
    );
  }
}
