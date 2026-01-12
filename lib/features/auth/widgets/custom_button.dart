import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class CustomAuthButton extends StatelessWidget {
  const CustomAuthButton({super.key, this.onTap, required this.text, this.color, this.textColor});
final Function()? onTap;
final String text;
final Color? color;
final Color? textColor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap,
      child: Container(

          decoration: BoxDecoration(border: Border.all(color: Colors.white),
              color: color??Colors.white,
              borderRadius: BorderRadius.circular(4)
          ),
          width: double.infinity,
          height: 45,

          child: Center(child: CustomText(text: text,weight: FontWeight.w500,
            color: textColor??AppColors.primaryColor,size: 15,))),
    );
  }
}
