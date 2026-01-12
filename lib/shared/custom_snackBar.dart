import 'package:flutter/material.dart';

import 'custom_text.dart';

SnackBar customSnack(errorMsg){
  return   SnackBar(
behavior: SnackBarBehavior.floating,
backgroundColor: Colors.red,
content:
CustomText(color: Colors.white,size: 14,weight: FontWeight.w600, text: errorMsg,),

  );
}