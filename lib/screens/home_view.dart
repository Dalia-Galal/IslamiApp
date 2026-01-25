import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/core/constants/image_path.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/quran/quran_view.dart';
import 'package:islami_app/hadith/hadith_view.dart';
import 'package:islami_app/sebha/sebha_view.dart';
import 'package:islami_app/radio/radio_view.dart';
import 'package:islami_app/time/time_view.dart';

class HomeView extends StatefulWidget {
  static const String routeName = "/Home";
  HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int selectedBottomBarIndex = 0;
  List<Widget> screens = [
    QuranView(),
    HadithView(),
    SebhaView(),
    RadioView(),
    TimeView(),
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 22.0),
        child: Scaffold(
          backgroundColor: Colors.black,
          body:
          Container(

              child: screens[selectedBottomBarIndex]),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: selectedBottomBarIndex,
            onTap: (index) {
              selectedBottomBarIndex = index;
              setState(() {});
            },
            items: [
              BottomNavigationBarItem(
                icon: Assets.icons.quranInactiveIcon.svg(width: 25, height: 25),
                activeIcon: Container(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(40),
                  ),

                  child: Assets.icons.quranActiveIcon.svg(width: 25, height: 25),
                ),
                label: 'Quran',
              ),
              BottomNavigationBarItem(
                icon: Assets.icons.hadithInactiveIcon.svg(width: 25, height: 25),
                activeIcon: Container(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(40),
                  ),

                  child: Assets.icons.hadithActiveIcon.svg(width: 25, height: 25),
                ),
                label: 'Hadith',
              ),
              BottomNavigationBarItem(
                icon: Assets.icons.sebhaInactiveIcon.svg(width: 25, height: 25),
                activeIcon: Container(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(40),
                  ),

                  child: Assets.icons.sebhaActiveIcon.svg(width: 25, height: 25),
                ),
                label: 'Sebha',
              ),
              BottomNavigationBarItem(
                icon: Assets.icons.radioInactiveIcon.svg(width: 25, height: 25),
                activeIcon: Container(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Assets.icons.radioActiveIcon.svg(width: 25, height: 25),
                ),
                label: 'Radio',
              ),
              BottomNavigationBarItem(
                icon: Assets.icons.timeInactiveIcon.svg(width: 25, height: 25),
                activeIcon: Container(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(40),
                  ),

                  child: Assets.icons.timeActiveIcon.svg(width: 25, height: 25),
                ),
                label: 'Time',
              ),
            ],

            // color: AppColors.primaryColor,
          ),
        ),
      ),
    );
  }
}
