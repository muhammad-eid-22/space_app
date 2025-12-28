import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:space_app/core/theme/theme_manager.dart';
import 'package:space_app/custom_icon_button.dart';
import 'package:space_app/planet.dart';
import 'core/gen/assets.gen.dart';
import 'core/theme/app_color.dart';

// ignore: must_be_immutable
class Details extends StatelessWidget {
  int index = 0;
  Details({super.key, required this.index});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          Assets.images.header.image(),
          Assets.images.gradiant.image(),
          Stack(
            children: [
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 24,
                      children: [
                        SizedBox(
                          height: 50,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: CustomIconButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  icon: Icon(Icons.arrow_back),
                                ),
                              ),
                              Text(
                                planetList[index].name,
                                textAlign: TextAlign.center,
                                style: ThemeManager
                                    .themeManager
                                    .textTheme
                                    .titleLarge,
                              ),
                            ],
                          ),
                        ),

                        Text(
                          planetList[index].title,
                          style: ThemeManager.themeManager.textTheme.titleLarge,
                        ),
                        SizedBox(
                          height: 400,
                          width: 400,
                          child: Flutter3DViewer(
                            src: planetList[index].src3dModel,
                          ),
                        ),
                        Text(
                          "About :",
                          style: ThemeManager.themeManager.textTheme.titleLarge,
                        ),
                        Text(
                          planetList[index].description,
                          style: ThemeManager.themeManager.textTheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.normal),
                        ),
                        Text(
                          "Distance from Sun (km) : ${planetList[index].distanceFromSun}",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                        Text(
                          "Length of Day (hours) : ${planetList[index].lengthOfDay}",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                        Text(
                          "Orbital Period (Earth years) : ${planetList[index].orbitalPeriod} ",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                        Text(
                          "Radius (km) : ${planetList[index].radius}",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                        Text(
                          "Gravity (m/s²) : ${planetList[index].gravity}",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                        Text(
                          "Surface Area (km²) : ${planetList[index].surfaceArea}",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
