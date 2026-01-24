import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/core/gen/assets.gen.dart';

class RadioCardWidget extends StatefulWidget {
  final String radioText;

  RadioCardWidget({super.key, required this.radioText});

  @override
  State<RadioCardWidget> createState() => _RadioCardWidgetState();
}

class _RadioCardWidgetState extends State<RadioCardWidget> {
  bool isPlaySelected = false;
  bool isVolumePressed = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        padding: EdgeInsets.only(top: 12),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Text(
              widget.radioText,
              style: Theme.of(
                context,
              ).textTheme.titleLarge!.copyWith(color: Colors.black),
            ),
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                (isPlaySelected)? Align(
                  heightFactor: 0.35,
                  child: Image.asset(
                    fit: BoxFit.cover,
                    Assets.images.maskGroup.path,
                    height: 97,
                  ),
                ):
                 Image.asset(
                          fit: BoxFit.fill,
                          Assets.images.mosque02.path,

                        ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  //spacing: 5,
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          if (isPlaySelected) {
                            isPlaySelected = false;
                          } else {
                            isPlaySelected = true;
                          }
                        });
                      },
                      icon: Icon(Icons.play_arrow_rounded, size: 60),
                      color: Colors.black,
                      isSelected: isPlaySelected,
                      selectedIcon: Icon(
                        Icons.pause,
                        size: 60,
                        color: Colors.black,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          if (isVolumePressed) {
                            isVolumePressed = false;
                          } else
                            isVolumePressed = true;
                        });
                      },
                      icon: Icon(Icons.volume_down_alt, size: 60),
                      isSelected: isVolumePressed,
                      selectedIcon: Icon(Icons.volume_mute, size: 60),
                      color: Colors.black,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
