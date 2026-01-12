import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.text, this.onTap,
    this.width, this.color, this.height, this.radius});
final String text;
final Function()? onTap;
final double? width;
final double? height;
final Color? color;
final double? radius;
  @override
  Widget build(BuildContext context) {
    return   GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
            color: color??AppColors.primaryColor
            ,borderRadius: BorderRadius.circular(radius??18)
        ),
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 15),
        child: Center(child: CustomText(text: text,color: Colors.white,)),
      ),
    );
  }
}
