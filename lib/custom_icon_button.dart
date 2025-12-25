import 'package:flutter/material.dart';
import 'package:space_app/core/theme/app_color.dart';

// ignore: must_be_immutable
class CustomIconButton extends StatelessWidget {
  void Function()? onPressed;
  Widget icon;
  CustomIconButton({super.key, required this.onPressed,required this.icon});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: icon,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(29)),
        iconColor: AppColors.white,
        iconSize: 28,
        padding: EdgeInsets.all(8),
      ),
    );
  }
}
