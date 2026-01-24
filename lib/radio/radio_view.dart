import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/radio/widgets/radio_card_widget.dart';
import 'package:islami_app/radio/widgets/tab_card_widget.dart';

class RadioView extends StatelessWidget {
  const RadioView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: Assets.images.radioBackground.provider(),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black, Colors.black.withAlpha(70)],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  Assets.images.headerImage.path,
                  fit: BoxFit.cover,
                  width: 291 /*MediaQuery.of(context).size.width*/,
                  height: 171,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: TabCardWidget(radioTabText: 'Radio')),
      
                    Expanded(child: TabCardWidget(radioTabText: 'Reciters')),
                  ],
                ),
      
                Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) => Builder(
                      builder: (context) {
                        return RadioCardWidget(
                          radioText: 'Radio Ibrahim Al-Akdar.',

                        );
                      },
                    ),
                    itemCount: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
