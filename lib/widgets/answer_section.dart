import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:perplexcity_fastapi_flutter/services/chat_web_service.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../Theme/colors.dart';

class AnswerSection extends StatefulWidget {
  const AnswerSection({super.key});

  @override
  State<AnswerSection> createState() => _AnswerSectionState();
}

class _AnswerSectionState extends State<AnswerSection> {
  bool isLoading = true;
  String fullResponse = """
Water is a **chemical** substance made of hydrogen and oxygen (H₂O) that is essential for all known forms of life. It is a clear, nearly colorless liquid at room temperature, forming rain, rivers, lakes, and oceans, and making up a large fraction of living organisms’ bodies.[1][2][3]

## Basic definition

- Water is an inorganic compound with the chemical formula H₂O, consisting of two hydrogen atoms bonded to one oxygen atom.[2][4][1]
- In pure form it is transparent, tasteless, and odorless, and appears very slightly bluish in thick layers.[5][4][1]
- It exists naturally in three states: solid (ice), liquid (water), and gas (water vapor or steam).[6][2]

## Physical properties

- At normal atmospheric pressure, pure water freezes at 0 °C and boils at 100 °C.[4][5]
- Its density is highest at about 4 °C (around 1 g/cm³), and ice is less dense than liquid water, so ice floats.[7][4]
- Water has high specific heat capacity and high heat of vaporization, so it can absorb or release a lot of heat with only small temperature changes.[7][4]

## Molecular structure and chemistry

- The H₂O molecule has a bent shape with a bond angle of about 104.5°, making it strongly polar (one side slightly positive, the other slightly negative).[1][4]
- Because of this polarity, water molecules form hydrogen bonds with each other, giving water high surface tension, relatively high boiling point, and unusual liquid properties for such a light molecule.[4][1][7]
- Water is amphoteric: it can act as both an acid and a base, and it undergoes slight self‑ionization to produce hydronium and hydroxide ions.[4]

## Water as a solvent

- Water is often called a “universal solvent” because it dissolves many ionic and polar substances, allowing salts, sugars, gases, and many biomolecules to stay in solution.[8][2][4]
- Its high dielectric constant helps separate and stabilize ions, which is crucial for biochemical reactions and electrical signaling in cells.[7][4]

## Role in Earth and life

- Water is the main component of Earth’s hydrosphere and covers about 71 % of the planet’s surface in oceans, seas, lakes, rivers, and ice.[9][1]
- It is a major component of living organisms; in humans, body water is roughly 55–75 % of body weight depending on age and sex.[10][1]
- In the body, water:  
  - Maintains cell structure and volume and participates in chemical reactions.[11][10]
  - Helps digestion, transport of nutrients and oxygen, temperature regulation, and removal of wastes such as urea via urine and sweat.[12][9][10]

## Environmental and practical importance

- Water cycles continuously through evaporation, condensation, and precipitation (the water cycle), redistributing heat and sustaining ecosystems.[13][1]
- It is essential for agriculture, industry, sanitation, and daily uses such as drinking, cooking, and cleaning.[9][12][11]
- Only a small fraction of Earth’s total water is readily usable freshwater, so overuse and pollution create shortages for many populations.[11][13]

If you want, the explanation can be adapted to a specific level (for example, class 6, 8, 10, or for competitive exams).

[1](https://en.wikipedia.org/wiki/Water)
[2](https://www.britannica.com/science/water)
[3](https://www.oxfordlearnersdictionaries.com/definition/english/water_1)
[4](https://www.vedantu.com/chemistry/physical-and-chemical-properties-of-water)
[5](https://www.merriam-webster.com/dictionary/water)
[6](https://www.biologyonline.com/dictionary/water)
[7](https://www.britannica.com/science/water/Physical-properties)
[8](https://www.ecosoft.com/post/physical-and-chemical-properties-of-water)
[9](https://byjus.com/chemistry/importance-of-water/)
[10](https://pmc.ncbi.nlm.nih.gov/articles/PMC2908954/)
[11](https://medcraveonline.com/IJH/the-importance-of-water-and-conscious-use-of-water.html)
[12](https://www.betterhealth.vic.gov.au/health/healthyliving/water-a-vital-nutrient)
[13](https://smartwatermagazine.com/q-a/what-water)
[14](https://dictionary.cambridge.org/dictionary/english/water)
[15](https://www.britannica.com/dictionary/water)
[16](https://dictionary.cambridge.org/us/dictionary/english/water)
[17](https://byjus.com/chemistry/physical-and-chemical-properties-of-water/)
[18](https://www.vedantu.com/english/importance-of-water-essay)
[19](https://en.wikipedia.org/wiki/Properties_of_water)
[20](https://www.amnh.org/explore/ology/water/what-is-water)
  """;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ChatWebService().contentStream.listen((data){
      if(isLoading){
        fullResponse ="";
      }
     setState(() {
       fullResponse += data['data'];
       isLoading = false;
     });
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16,),
        Text("Perplexcity" ,
        style: TextStyle(
          fontSize: 18, fontWeight: FontWeight.bold
        ),
        ),
        const SizedBox(height: 16,),
        Skeletonizer(
          enabled: isLoading,
          child: Markdown(
            data:fullResponse ,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
              codeblockDecoration: BoxDecoration(
                color: AppColors.cardColor,
                borderRadius: BorderRadius.circular(10),
              ),
              code: const TextStyle(fontSize: 16),

            ),
          ),
        ),

      ],
    );
  }
}
