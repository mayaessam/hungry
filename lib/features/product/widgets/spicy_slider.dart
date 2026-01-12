import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class SpicySlider extends StatefulWidget {
  const SpicySlider({super.key, required this.value, required this.onChanged});
final double value;
final ValueChanged<double>onChanged;

  @override
  State<SpicySlider> createState() => _SpicySliderState();
}

class _SpicySliderState extends State<SpicySlider> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset('assets/detail/sandwitch.png',height: 300,width: 150,),
        Spacer(),
        Column(
          children: [
            CustomText(text: 'Customize Your Burger\n to Your Tastes.\n Ultimate Experience'),
            Slider(
              max: 1,
              min: 0,
              value: widget.value, onChanged: widget.onChanged,
              activeColor: AppColors.primaryColor,
              inactiveColor: Colors.grey.shade400,),
            Row(
              children: [
                CustomText(text: '🥶'),
                Gap(110),
                CustomText(text: '🌶️'),
              ],
            )
          ],
        )

      ],
    );
  }
}
