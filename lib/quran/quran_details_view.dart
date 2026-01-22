import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/theme/theme_manager.dart';
import 'package:islami_app/models/sura_data.dart';

class QuranDetailsView extends StatefulWidget {
  static const String routeName = "/Quran_Details";
  const QuranDetailsView({super.key});

  @override
  State<QuranDetailsView> createState() => _QuranDetailsViewState();
}

class _QuranDetailsViewState extends State<QuranDetailsView> {
  @override
  Widget build(BuildContext context) {

    SuraData suraData = ModalRoute.of(context)!.settings.arguments as SuraData;
    if(verses.isEmpty) _loadQuranText(suraData.suraNumber);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: true,
        toolbarTextStyle: ThemeManager.themeData.textTheme.titleLarge,
        foregroundColor: ThemeManager.themeData.primaryColor,
        title: Text(suraData.suraNameEn),
      ),
      body: SizedBox(
        height: double.infinity,
        child: Stack(
          alignment: AlignmentGeometry.bottomCenter,
          children: [
            Image.asset(Assets.images.imgBottomDecoration.path),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(Assets.images.imgLeftCorner.path),
                      Text(
                        suraData.suraNameAr,
                        style: ThemeManager.themeData.textTheme.headlineSmall,
                      ),
                      Image.asset(Assets.images.imgRightCorner.path),
                    ],
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        if(verses[index].isEmpty) return Text('');
                       else  return Text(
                          '${[index + 1]}${verses[index]}',
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.center,
                          style: ThemeManager.themeData.textTheme.titleLarge!
                              .copyWith(color: AppColors.primaryColor),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(height: 10);
                      },
                      itemCount: verses.length,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<String> verses = [];

  Future<void> _loadQuranText(String suraNumber) async {
    String quranText = await rootBundle.loadString('assets/files/quran/${suraNumber}.txt');
    verses = quranText.split('\n');
    setState(() {});
  }
}
