import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

import '../../../shared/custom_text.dart';

class CardItem extends StatelessWidget {
  const CardItem({super.key, required this.image, required this.desc, required this.name, required this.rate});
final String image,desc,name,rate;
  @override
  Widget build(BuildContext context) {
    return  Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(image,width: 180,),
            Gap(9),
            CustomText(text: desc,weight: FontWeight.bold,),
            CustomText(text: name),
            CustomText(text:rate),

          ],
        ),
      ),
    );
  }
}
