import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:perplexcity_fastapi_flutter/Theme/colors.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/chat_web_service.dart';

class SourcesSection extends StatefulWidget {
  const SourcesSection({super.key});

  @override
  State<SourcesSection> createState() => _SourcesSectionState();
}

class _SourcesSectionState extends State<SourcesSection> {
  bool isloading = true;
  List searchResults = [
    {
      "title": "What Is Water?",
      "url": "https://www.britannica.com/science/water"
    },
    {
      "title": "Water | Chemical Compound",
      "url": "https://www.nationalgeographic.org/encyclopedia/water/"
    },
    {
      "title": "Properties of Water",
      "url": "https://www.usgs.gov/special-topics/water-science-school/science/properties-water"
    }
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    ChatWebService().searchResultStream.listen((data){
     setState(() {
       searchResults = data['data'];
       isloading = false;
     });
    });
  }

  Future<void> _openUrl(String url) async{
    final uri = Uri.parse(url);
    if(!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication
    )){
      throw ' Could not lunch $url';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.source_outlined , color: Colors.white , size: 24,),
            SizedBox(width: 8,),
            Text("Sources" , style: TextStyle(
              fontSize: 18 , fontWeight: FontWeight.bold
            ),),
          ],
        ),
        const SizedBox(height: 16,),
        Skeletonizer(
          enabled: isloading,
          child: LayoutBuilder(
            builder: (context , constraints) {
              final screenWidth = constraints.maxWidth;
              const spacing = 16.0;

              final itemWidth = (screenWidth - spacing) / 2 ;

              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: searchResults.map((res) {
                  return InkWell(
                    onTap: () => _openUrl(res['url']),
                    child: Container(
                      width: kIsWeb ? 150 : itemWidth,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.cardColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Text(res['title'] , style: TextStyle(fontWeight: FontWeight.w500),
                          maxLines: 2, overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 8,),
                          Text(res['url'] , style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                          maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            }
          ),
        )
      ],
    );
  }
}
