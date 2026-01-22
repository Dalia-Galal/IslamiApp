import 'package:flutter/material.dart';
import 'package:islami_app/models/intro_screen_data.dart';
import 'package:islami_app/screens/home_view.dart';
import 'package:islami_app/widgets/custom_painter_widget.dart';
import 'package:islami_app/widgets/onboarding_custom_widget.dart';
import 'package:onboarding/onboarding.dart';

class OnBoarding extends StatelessWidget {
  static const String routeName = "/On_Boarding";
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Onboarding(
      swipeableBody: [
        OnboardingCustomWidget(
          introScreenData: IntroScreenData(
            image: 'assets/images/img_2.png',
            title: 'Welcome To Islami App',
          ),
        ),
        OnboardingCustomWidget(
          introScreenData: IntroScreenData(
            image: 'assets/images/kabba.png',
            title: 'Welcome To Islami',
            description: 'We Are Very Excited To Have You In Our Community',
          ),
        ),
        OnboardingCustomWidget(
          introScreenData: IntroScreenData(
            image: 'assets/images/reading.png',
            title: 'Reading the Quran',
            description: 'Read, and your Lord is the Most Generous',
          ),
        ),

        OnboardingCustomWidget(
          introScreenData: IntroScreenData(
            image: 'assets/images/bearish.png',
            title: 'Bearish',
            description: 'Praise the name of your Lord, the Most High',
          ),
        ),
        OnboardingCustomWidget(
          introScreenData: IntroScreenData(
            image: 'assets/images/radio.png',
            title: 'Holy Quran Radio',
            description:
                'You can listen to the Holy Quran Radio through the application for free and easily',
          ),
        ),
      ],
      startIndex: 0,
      onPageChanges:
          (netDragDistance, pagesLength, currentIndex, slideDirection) {},
      buildHeader:
          (
            context,
            netDragDistance,
            pagesLength,
            currentIndex,
            setIndex,
            slideDirection,
          ) {
            return Image.asset('assets/images/header_image.png');
          },
      buildFooter:
          (
            context,
            netDragDistance,
            pagesLength,
            currentIndex,
            setIndex,
            slideDirection,
          ) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      {
                        if (currentIndex == 0) {
                          return;
                        }
                        setIndex(currentIndex - 1);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                    ),
                    child: (currentIndex == 0)
                        ? Text(' ')
                        : Text(
                            'Back',
                            style: TextStyle(
                              color: Color(0xFFE2BE7F),
                              fontSize: 18,
                            ),
                          ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 100,
                    alignment: Alignment.center,
                    child: Indicator(
                      painter: CustomPainterWidget(
                        netDragPercent: netDragDistance,
                        pagesLength: pagesLength,
                        currentPageIndex: currentIndex,
                        slideDirection: slideDirection,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (currentIndex < pagesLength - 1) {
                        setIndex(currentIndex + 1);
                      } else {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return HomeView();
                            },
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                    ),
                    child: Text(
                      'Next',
                      style: TextStyle(color: Color(0xFFE2BE7F), fontSize: 18),
                    ),
                  ),
                ),
              ],
            );
          },
      animationInMilliseconds: 100,
    );
  }
}

onPressed() {}
