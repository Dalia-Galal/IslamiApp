import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/hadith/widgets/hadith_card_widget.dart';
import 'package:islami_app/models/hadith_data.dart';

class HadithView extends StatefulWidget {
  static const routeName = '/Hadith_View';
  const HadithView({super.key,});

  @override
  State<HadithView> createState() => _HadithViewState();
}

class _HadithViewState extends State<HadithView> {

  @override
  Widget build(BuildContext context) {
    if(hadithList.isEmpty) _loadHadithText();
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Assets.images.hadithBackground.provider(),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        children: [
          Image.asset(
            Assets.images.headerImage.path,
            width: MediaQuery.of(context).size.width * 0.8,
          ),
          CarouselSlider(
            items:hadithList.map((e) => HadithCardWidget(hadithData:e),).toList(),
            options: CarouselOptions(
              height: MediaQuery.of(context).size.height * 0.62,
              aspectRatio: 16 / 9,
              viewportFraction: 0.75,
              initialPage: 0,
              enableInfiniteScroll: true,
              reverse: false,
              autoPlay: false,
              autoPlayInterval: Duration(seconds: 3),
              autoPlayAnimationDuration: Duration(milliseconds: 800),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
              enlargeFactor: 0.3,
              //onPageChanged: callbackFunction,
              scrollDirection: Axis.horizontal,
            ),
          ),
        ],
      ),
    );
  }

  List<HadithData>hadithList=[];

  Future<void> _loadHadithText() async {
    for (int i = 1; i <= 50; i++) {
      String hadithText = await rootBundle.loadString(
        'assets/files/hadith/h$i.txt',
      );
      int titleLength=hadithText.trim().indexOf('\n');
      String hadithTitle=hadithText.substring(0,titleLength);
      String hadithBody=hadithText.substring(titleLength);
      HadithData hadithData = HadithData(hadithTitle: hadithTitle, hadithBody: hadithBody);
      hadithList.add(hadithData);
      setState(() {});
    }

  }
}
