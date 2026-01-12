import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_button.dart';
import '../../../shared/custom_text.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key, required this.image, required this.text, required this.desc, this.onAdd, this.onMin, this.onRemove, required this.num});
final String image,text,desc;
final Function ()?onAdd;
final Function ()?onMin;
final Function ()?onRemove;
final int num;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(image, width: 100),
              CustomText(text: text, weight: FontWeight.bold),
              CustomText(text: desc),
            ],
          ),
          Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: onAdd,
                    child: CircleAvatar(
                      child: Icon(
                        CupertinoIcons.add,
                        color: Colors.white,
                      ),
                      backgroundColor: AppColors.primaryColor,
                    ),
                  ),
                  Gap(20),
                  CustomText(
                    text: num.toString(),
                    weight: FontWeight.bold,
                    size: 18,
                  ),
                  Gap(20),

                  GestureDetector(
                    onTap: onMin,
                    child: CircleAvatar(
                      child: Icon(
                        CupertinoIcons.minus,
                        color: Colors.white,
                      ),
                      backgroundColor: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),Gap(20),
              GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 140,height: 45,decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8)
                  ,color: AppColors.primaryColor,
                ),
                  child: Center(child: CustomButton(text: 'remove')),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
