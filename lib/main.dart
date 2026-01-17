import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'Pages/Home_Screen.dart';
import 'Pages/chat_page.dart';
import 'Theme/colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PerplexAI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
      scaffoldBackgroundColor: Colors.black.withOpacity(0.93),
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.submitButton),
        textTheme:GoogleFonts.interTextTheme(
            ThemeData.dark().textTheme.copyWith(
              bodyMedium: const TextStyle(
                fontSize: 15,
                color: AppColors.whiteColor,
              )
            ),
        ),
      ),

      home: HomeScreen(),
    );
  }
}