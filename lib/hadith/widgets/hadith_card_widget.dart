import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/theme/theme_manager.dart';
import 'package:islami_app/models/hadith_data.dart';

class HadithCardWidget extends StatelessWidget {
  final HadithData hadithData;
  const HadithCardWidget( {super.key,required this.hadithData});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        alignment: AlignmentGeometry.topCenter,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 40),
              Expanded(
                child: Assets.images.hadithCardBackgroundImg.image(
                  fit: BoxFit.cover,
                ),
              ),
              Image.asset(
                Assets.images.imgBottomDecoration.path,
                color: Colors.black,
              ),
            ],
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      Assets.images.imgLeftCorner.path,
                      color: Colors.black,
                      width: 92,
                    ),
                    Image.asset(
                      Assets.images.imgRightCorner.path,
                      color: Colors.black,
                      width: 92,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(
            horizontal: 20.0,),
            child: SingleChildScrollView(
              physics: ClampingScrollPhysics(),
              child: Column(mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 40,),
                  Text(
                   hadithData.hadithTitle,
                    style: ThemeManager.themeData.textTheme.headlineSmall!.copyWith(
                      color: Colors.black,
                    ),textAlign: TextAlign.center
                  ),
                  Text(
                    hadithData.hadithBody,
                    style: ThemeManager.themeData.textTheme.bodyLarge!.copyWith(
                      color: Colors.black,
                    ),textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
