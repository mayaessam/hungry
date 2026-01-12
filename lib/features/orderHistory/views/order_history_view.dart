import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import '../../../shared/custom_button.dart';
import '../../../shared/custom_text.dart';

class OrderHistoryView extends StatelessWidget {
  const OrderHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Order History',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: ListView.separated(
            physics: const BouncingScrollPhysics(),
            itemCount: 4,
            separatorBuilder: (_, __) => const Gap(12),
            itemBuilder: (context, index) {
              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// 🧾 Order item row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            'assets/home/cheeseBurger.png',
                            width: 100,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                CustomText(
                                  text: 'Hamburger',
                                  weight: FontWeight.bold,
                                ),
                                Gap(4),
                                CustomText(text: 'Qty : 3'),
                                CustomText(text: 'Price : \$14'),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const Gap(12),


                      Align(
                        alignment: Alignment.center,
                        child: CustomButton(
                          color: Colors.grey.shade400,
                          width: double.infinity,
                          text: 'Reorder',
                          onTap: () {
                            // Add your reorder logic here
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
