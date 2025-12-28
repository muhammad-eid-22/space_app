import 'package:flutter/material.dart';
import 'package:space_app/custom_bottom_nav_bar.dart';
import 'package:space_app/core/theme/app_color.dart';
import 'package:space_app/exolore.dart';
import 'core/gen/assets.gen.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Assets.images.introImage.image(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(),
                Text(
                  "Explore\nThe\nUniverse",
                  style: Theme.of(context).textTheme.displaySmall,
                  textAlign: TextAlign.start,
                ),
                Spacer(),
                CustomBottomNavBar(text: "Explore", screen: Explore()),
                SizedBox(
                  height: 40,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
