import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/checkout/widgets/orderDetails_widget.dart';
import 'package:hungry/shared/custom_text.dart';

import '../../../shared/custom_button.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String selectedMethod = 'Cash';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Order Summary',
                size: 20,
                weight: FontWeight.w500,
              ),
              Gap(10),
              OrderdetailsWidget(
                order: '20',
                taxes: '3',
                fees: '6',
                total: '100',
              ),
              Gap(80),
              CustomText(
                text: 'Payment methods',
                size: 20,
                weight: FontWeight.w500,
              ),
              Gap(20),
              ListTile(
                onTap: () {
                  selectedMethod = "Cash";
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                tileColor: Color(0xff3C2F2F),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
                leading: Image.asset(
                  width: 50,
                  'assets/icons/dollar Background Removed 1.png',
                ),
                title: CustomText(
                  text: 'Cach on delivery',
                  color: Colors.white,
                ),
                trailing: Radio<String>(
                  value: 'cash',
                  groupValue: selectedMethod,
                  onChanged: (v) {
                    setState(() {
                      selectedMethod = v!;
                    });
                  },
                  activeColor: Colors.white,
                ),
              ),
              Gap(10),
              ListTile(
                onTap: () {
                  selectedMethod = "visa";
                },

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                tileColor: Colors.grey.shade400,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 2,
                  horizontal: 16,
                ),
                leading: Image.asset(width: 50, 'assets/icons/visa.png'),
                title: CustomText(
                  text: 'Cach on delivery',
                  color: Colors.white,
                ),
                subtitle: CustomText(
                  text: '**** **** ****',
                  color: Colors.white,
                ),
                trailing: Radio<String>(
                  value: 'visa',
                  groupValue: selectedMethod,
                  onChanged: (v) {
                    setState(() {
                      selectedMethod = v!;
                    });
                  },
                  activeColor: Colors.white,
                ),
              ),
              Gap(5),
              Row(
                children: [
                  Checkbox(
                    value: true,
                    onChanged: (v) {},
                    activeColor: Colors.red,
                  ),
                  CustomText(text: 'Save card details for future payments'),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.grey, blurRadius: 15, offset: Offset(0, 0)),
          ],
        ),
        height: 110,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  CustomText(text: 'Total', size: 20),
                  CustomText(text: '\$18', size: 27),
                ],
              ),
              SizedBox(
                height: 60,
                child: CustomButton(
                  text: 'Pay Now',
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Dialog(
                          backgroundColor: Colors.transparent,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 260,
                            ),
                            child: Container(

                              padding: EdgeInsets.all(20),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.white,
                              ),

                              child: Column(
                                children: [
                                  Gap(40),
                                  CircleAvatar(
                                    child: Icon(
                                      CupertinoIcons.check_mark,
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                    backgroundColor: AppColors.primaryColor,
                                  ),
                                  CustomText(
                                    text: 'Success',size: 20,
                                    color: AppColors.primaryColor,
                                  ),
                                  CustomText(
                                    text: 'Your payment was successful',
                                  ),Spacer(),
                                  CustomButton(text: 'close',onTap: (){
                                    Navigator.pop(context);
                                  },)
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
