import 'package:flutter/material.dart';
import 'package:islami_app/models/intro_screen_data.dart';

class OnboardingCustomWidget extends StatelessWidget {
  IntroScreenData? introScreenData;
  OnboardingCustomWidget({super.key, required this.introScreenData});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              flex: 3,
              child: Image.asset(introScreenData!.image,),),
            Expanded(
              child: Center(
                child: Text(
                  introScreenData!.title,
                  style: TextStyle(
                    decoration: TextDecoration.none,
                    color: Color(0xFFE2BE7F),
                    fontWeight: FontWeight.w700,

                    fontSize: 24,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Text(
                introScreenData?.description ?? '',
                textAlign: TextAlign.center,
                style: TextStyle(
                  decoration: TextDecoration.none,
                  color: Color(0xFFE2BE7F),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
