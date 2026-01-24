import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_colors.dart';

class TabCardWidget extends StatelessWidget {
  final String radioTabText;
  const TabCardWidget({super.key,
  required this.radioTabText});

  @override
  Widget build(BuildContext context) {
    return
      Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
        padding: EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppColors.primaryColor,
          borderRadius:BorderRadiusGeometry.circular(16)),
          child: Text(radioTabText,textAlign: TextAlign.center,)),
      );
  }
}
