import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/core/constants/image_path.dart';
import 'package:islami_app/core/constants/app_colors.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImagePath.backGroundQuran),
            fit: BoxFit.cover,
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.primaryColor,
        // selectedItemColor: Colors.white,
        // unselectedItemColor: Colors.black,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/quran_inactive_icon.svg'),
            label: 'Quran',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/hadith_inactive_icon.svg'),
            label: 'Hadith',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/sebha_inactive_icon.svg'),
            label: 'Sebha',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/radio_inactive_icon.svg'),
            label: 'Radio',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/time_inactive_icon.svg'),
            label: 'Time',
          ),
        ],

        // color: AppColors.primaryColor,
      ),
    );
  }
}
