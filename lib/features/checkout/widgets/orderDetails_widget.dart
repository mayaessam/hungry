import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

import '../../../shared/custom_text.dart';
import '../views/checkOut_view.dart';

class OrderdetailsWidget extends StatelessWidget {
  const OrderdetailsWidget({super.key, required this.order, required this.taxes, required this.fees, required this.total});
final String order,taxes,fees,total;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        checkoutWidget('order',order,false,false) , Gap(10),
        checkoutWidget('Taxes',taxes,false,false),  Gap(10),
        checkoutWidget('Delivery Fees',fees,false,false),
        Gap(10),
        Divider(),
        Gap(10),
        checkoutWidget('Total',total,true,false),
        Gap(10),
        checkoutWidget('Estimated delivery ime','15:30 min',true,true),

      ],
    );
  }
}

Widget checkoutWidget(title,price,isBold,isSmall){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      CustomText(text: title,size:isSmall?12: 20,
          weight: isBold?FontWeight.bold:FontWeight.w400,
          color: isBold?Colors.black:Colors.grey.shade600),
      CustomText(text: '$price\$',size: isSmall?15: 20,
        weight:isBold?FontWeight.bold: FontWeight.w400,
        color: isBold?Colors.black:Colors.grey.shade600,),
    ],
  );
}