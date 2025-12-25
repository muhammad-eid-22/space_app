import 'package:flutter/material.dart';
import 'package:space_app/core/theme/theme_manager.dart';
import 'package:space_app/custom_bottom_nav_bar.dart';
import 'package:space_app/custom_icon_button.dart';
import 'package:space_app/details.dart';

import 'core/gen/assets.gen.dart';
import 'core/theme/app_color.dart';

class Explore extends StatelessWidget {
  const Explore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Assets.images.header.image(),
              Assets.images.gradiant.image(),
            ],
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                spacing: 24,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Explore",
                    style: ThemeManager.themeManager.textTheme.titleLarge,
                  ),
                  Spacer(),
                  Text(
                    "Which planet would you like to explore?",
                    style: ThemeManager.themeManager.textTheme.titleLarge,
                  ),
                  Assets.images.earth.image(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomIconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back),
                      ),
                      Text(
                        "Earth",
                        style: ThemeManager.themeManager.textTheme.titleLarge,
                      ),
                      CustomIconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Details(),
                            ),
                          );
                        },
                        icon: Icon(Icons.arrow_forward),
                      ),
                    ],
                  ),
                  Spacer(),
                  CustomBottomNavBar(
                    text: "Explore Earth",
                    screen: Details(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
