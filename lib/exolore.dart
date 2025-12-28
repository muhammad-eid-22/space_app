import 'package:flutter/material.dart';
import 'package:space_app/core/theme/theme_manager.dart';
import 'package:space_app/custom_bottom_nav_bar.dart';
import 'package:space_app/custom_icon_button.dart';
import 'package:space_app/details.dart';
import 'package:space_app/planet.dart';

import 'core/gen/assets.gen.dart';
import 'core/theme/app_color.dart';

class Explore extends StatefulWidget {
  const Explore({super.key});

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
            child: Container(
              margin: EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Explore",
                    style: ThemeManager.themeManager.textTheme.titleLarge,
                  ),
                  SizedBox(height: height*0.07),
                  Text(
                    "Which planet would you like to explore?",
                    style: ThemeManager.themeManager.textTheme.titleLarge,
                  ),
                  SizedBox(height: height*0.06),
                  SizedBox(
                    height: height*0.4,
                    width: double.infinity,
                    child: Image.asset(planetList[index].srcImage),
                  ),
                  SizedBox(height: height*0.03),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomIconButton(
                        onPressed: () {
                          setState(() {
                            if (index > 0) index--;
                          });
                        },
                        icon: Icon(Icons.arrow_back),
                      ),
                      Text(
                        planetList[index].name,
                        style: ThemeManager.themeManager.textTheme.titleLarge,
                      ),
                      CustomIconButton(
                        onPressed: () {
                          setState(() {
                            if (index < planetList.length - 1) index++;
                          });
                        },
                        icon: Icon(Icons.arrow_forward),
                      ),
                    ],
                  ),
                  SizedBox(height: height*0.04),
                  CustomBottomNavBar(
                    text: "Explore ${planetList[index].name}",
                    screen: Details(index: index),
                  ),
                  SizedBox(height: height*0.04),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
