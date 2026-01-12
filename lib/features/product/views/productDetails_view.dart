import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

import '../../../shared/custom_button.dart';
import '../widgets/spicy_slider.dart';
import '../widgets/topping_card.dart';

class ProductdetailsView extends StatefulWidget {
  const ProductdetailsView({super.key});

  @override
  State<ProductdetailsView> createState() => _ProductdetailsViewState();
}

class _ProductdetailsViewState extends State<ProductdetailsView> {
double value=0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor:Colors.white,
        leading: GestureDetector(
            onTap: (){
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            SpicySlider(
              value: value,
              onChanged: (v){
               setState((){
                 value=v;

               });
               print(value);
              },
            ),
            Gap(50),
            CustomText(text: 'Toppings',size: 20,),
              Gap(30),
              SingleChildScrollView(

                scrollDirection: Axis.horizontal,
                child: Row(

                  children:
                 List.generate(4, (index){
                   return
                     Padding(
                       padding: const EdgeInsets.symmetric(horizontal: 8.0),
                       child: ToppingCard(imagePath: 'assets/test/tomato.png'
                       , label: 'tomato'
                       , onAdd: () {  },

                                        ),
                     );
                 })

                ),
              ),
              Gap(50),
              CustomText(text: 'Side Options',size: 20,),
              Gap(30),
              SingleChildScrollView(

                scrollDirection: Axis.horizontal,
                child: Row(

                    children:
                    List.generate(4, (index){
                      return
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: ToppingCard(imagePath: 'assets/test/tomato.png'
                            , label: 'tomato'
                            , onAdd: () {  },

                          ),
                        );
                    })

                ),
              ),
              Gap(50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Column(
                    children: [
                      CustomText(text: 'Total',size: 20,),
                      CustomText(text: '\$18',size: 27,),
                    ],
                  ),
                  CustomButton(text: 'Add To Cart',onTap: (){},)
                ],
              )

          ],),
        ),
      ),

    );
  }
}
