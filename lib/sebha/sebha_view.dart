import 'dart:async';
import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';

class SebhaView extends StatefulWidget {
  const SebhaView({super.key});

  @override
  State<SebhaView> createState() => _SebhaViewState();
}

class _SebhaViewState extends State<SebhaView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Timer timer;
  List<String> tasbeehList = ['ٍسبحان الله', 'الحمد لله', 'الله أكبر'];
  int currentZekrIndex = 0;

  @override
  void initState() {
    super.initState();
    // Create an animation controller
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 33),
    )..repeat();

    timer = Timer.periodic(const Duration(seconds: 33), (timer) {
      setState(() {
        currentZekrIndex = (currentZekrIndex + 1) % tasbeehList.length;

      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Assets.images.sebhaBackground.provider(),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.black.withAlpha(70)],
              begin: AlignmentGeometry.bottomRight,
              end: AlignmentGeometry.topLeft,
            ),
          ),
          child: Column(
            //mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              Image.asset(
                Assets.images.headerImage.path,
                fit: BoxFit.cover,
                width:291 /*MediaQuery.of(context).size.width*/,
                height: 171,
              ),
              SizedBox(height: 20,),
              Text(
                'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: 50,),
              Padding(
                padding: const EdgeInsets.all(26.0),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    RotationTransition(
                      alignment: Alignment.center,
                      turns: _controller,
                      child: Container(
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Image.asset(
                          Assets.images.sebhaBody1.path,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Text(
                      tasbeehList[currentZekrIndex],
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

}
