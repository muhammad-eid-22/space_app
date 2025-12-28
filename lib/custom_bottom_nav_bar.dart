import 'package:flutter/material.dart';
import 'package:space_app/core/theme/app_color.dart';

class CustomBottomNavBar extends StatelessWidget {
  final String? text;
  final Widget  screen;
  const CustomBottomNavBar({super.key, this.text, required this.screen});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) {
            return screen;
          }),
        );
      },
      style: ElevatedButton.styleFrom(
        overlayColor: AppColors.black,
        backgroundColor: AppColors.red,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(29)),
        iconColor: AppColors.white,
        iconSize: 28,
        padding: EdgeInsets.all(width*0.02),
      ),

      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: width*0.02),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text ?? "", style: Theme.of(context).textTheme.titleMedium),
            Icon(Icons.arrow_forward_rounded),
          ],
        ),
      ),
    );
  }
}
