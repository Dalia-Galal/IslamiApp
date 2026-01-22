import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/theme/theme_manager.dart';
import 'package:islami_app/models/sura_data.dart';

class SuraListCustomWidget extends StatelessWidget {
  final SuraData suraData;
  final Function onTap;
  SuraListCustomWidget({
    super.key,
    required this.suraData,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: () {
        onTap.call();
      },
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: Assets.icons.suraNumberIcon.provider(),
              ),
            ),
            child: Text(
              suraData.suraNumber,
              style: ThemeManager.themeData.textTheme.titleMedium,
            ),
          ),
          SizedBox(width: 24),
          Column(crossAxisAlignment:CrossAxisAlignment.start ,
            children: [
              Text(
                suraData.suraNameEn,
                style: ThemeManager.themeData.textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                ),
              ),
              Text(
                suraData.versesCount,
                style: ThemeManager.themeData.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Spacer(),
          Text(
            suraData.suraNameAr,
            style: ThemeManager.themeData.textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}
