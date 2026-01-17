import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perplexcity_fastapi_flutter/services/chat_web_service.dart';

import '../Theme/colors.dart';
import '../widgets/search_section.dart';
import '../widgets/side_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    ChatWebService().connect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        drawer: SideBar(),
        appBar: kIsWeb
            ? null
            : AppBar(
                backgroundColor: Colors.black,
                leadingWidth: 300,
                leading: Row(
                  children: [
                    Builder(
                      builder: (context) => IconButton(
                        onPressed: () {
                          Scaffold.of(context).openDrawer();
                        },
                        icon: const Icon(Icons.menu, color: Colors.white),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child:
                          SvgPicture.asset('assets/icons/perplexity-logo.svg'),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 5),
                      child: SvgPicture.asset(
                        'assets/icons/perplexity-text.svg',
                        color: Colors.white,
                      ),
                    ),
                  ],
                )),
        body: Row(
          children: [
            //Side Bar
            kIsWeb ? SideBar() : SizedBox(),
            Expanded(
              child: Column(
                children: [
                  Expanded(child: search_section()),

                  // StreamBuilder(
                  //     stream: ChatwebService().contentStream,
                  //     builder: (context,snapshot) {
                  //       if(snapshot.connectionState == ConnectionState.waiting){
                  //         return const Center(
                  //           child: CircularProgressIndicator(),
                  //         );
                  //       }
                  //       fullResponse += snapshot.data?['data'] ;
                  //
                  //       return Text(fullResponse);
                  //
                  //     }
                  //
                  // ),
                  //nav bar
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text("Pro",
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.footerGrey,
                              )),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text("Enterprise",
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.footerGrey,
                              )),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text("Store",
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.footerGrey,
                              )),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text("Blog",
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.footerGrey,
                              )),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text("Carriers",
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.footerGrey,
                              )),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text("English (English)",
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.footerGrey,
                              )),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ));
  }
}
