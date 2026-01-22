import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/core/theme/theme_manager.dart';
import 'package:islami_app/hadith/hadith_view.dart';
import 'package:islami_app/quran/quran_details_view.dart';
import 'package:islami_app/quran/quran_view.dart';
import 'package:islami_app/screens/home_view.dart';
import 'package:islami_app/screens/on_boarding.dart';

void main() {
  runApp(
   MyApp()
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      theme: ThemeManager.themeData,
      debugShowCheckedModeBanner: false,
      initialRoute: OnBoarding.routeName,
      routes:{
        QuranDetailsView.routeName:(context)=>QuranDetailsView(),
        OnBoarding.routeName:(context)=>OnBoarding(),
        QuranView.routeName:(context)=>QuranView(),
        HomeView.routeName:(context)=>HomeView(),
        HadithView.routeName:(context)=>HadithView(),
      },
    );
  }
}
