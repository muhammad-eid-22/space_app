import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:space_app/core/theme/theme_manager.dart';
import 'package:space_app/custom_icon_button.dart';
import 'core/gen/assets.gen.dart';
import 'core/theme/app_color.dart';

class Details extends StatelessWidget {
  const Details({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: EdgeInsetsGeometry.all(4),
          child: CustomIconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back),
          ),
        ),
        title: Text(
          "Earth",
          textAlign: TextAlign.center,
          style: ThemeManager.themeManager.textTheme.titleLarge,
        ),
        centerTitle: true,
      ),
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
                        Text(
                          "Earth: Our Blue Marble",
                          style: ThemeManager.themeManager.textTheme.titleLarge,
                        ),
                        SizedBox(
                          height: 300,
                          child: Flutter3DViewer(src: "assets/3d/earth.glb"),
                        ),
                        Text(
                          "About :",
                          style: ThemeManager.themeManager.textTheme.titleLarge,
                        ),
                        Text(
                          "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.",
                          style: ThemeManager.themeManager.textTheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.normal),
                        ),
                        Text(
                          "Distance from Sun (km) : 149598026",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                        Text(
                          "Length of Day (hours) : 23.93",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                        Text(
                          "Orbital Period (Earth years) : 1 ",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                        Text(
                          "Radius (km) : 6371",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                        Text(
                          "Gravity (m/s²) : 9.81",
                          style: ThemeManager.themeManager.textTheme.bodyLarge,
                        ),
                        Text(
                          "Surface Area (km²) : 5.10 × 10⁸",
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
