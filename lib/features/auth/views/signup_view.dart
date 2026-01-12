import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hungry/core/Network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/views/login_view.dart';
import 'package:hungry/features/auth/widgets/custom_button.dart';
import 'package:hungry/shared/custom_textfield.dart';

import '../../../core/constants/app_colors.dart';
import '../../../root.dart';
import '../../../shared/custom_snackBar.dart';
import '../../../shared/custom_text.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  @override
  Widget build(BuildContext context) {
    TextEditingController _emailController=TextEditingController();
    TextEditingController _passwordController=TextEditingController();
    TextEditingController _confirmPasswordController=TextEditingController();
    TextEditingController _nameController=TextEditingController();
    final GlobalKey <FormState> formKey=GlobalKey <FormState>();
    bool isLoading =false;
    AuthRepo authRepo=AuthRepo();
    Future <void>signup()async{
      if(formKey.currentState!.validate()){
        try{
          setState(() {
            isLoading=true;
          });
          final user=  await authRepo.signup(_nameController.text.trim(),_emailController.text.trim()
              , _passwordController.text.trim());
          if(user !=null){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>Root()));
          }
        }catch(e){
          String errMsg='error in register';
          if(e is ApiError){
            errMsg=e.message;
          }
          ScaffoldMessenger.of(context).showSnackBar(
              customSnack(errMsg));
        }
      }


    }
    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: (){
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          body: Center(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Gap(200),
                  SvgPicture.asset('assets/logo/logo.svg',color: AppColors.primaryColor,),
                  Gap(60),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                           topLeft: Radius.circular(30),topRight: Radius.circular(30)
                        ),
                        color: AppColors.primaryColor
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Gap(30),
                            CustomTextfield(hint: 'Name',
                                isPassword: false, controller: _nameController)
                            ,Gap(15),
                            CustomTextfield(hint: 'Email Address',
                                isPassword: false, controller: _emailController)
                            ,Gap(15),
                            CustomTextfield(hint: 'Password',
                                isPassword: true, controller: _passwordController)
        
                            ,Gap(15), isLoading?CupertinoActivityIndicator(color: Colors.white,):
                            CustomAuthButton(text: "sign Up",
                              onTap: signup,
                            )   ,Gap(15),
                            CustomAuthButton(
                              textColor: Colors.white,
                              color: Colors.transparent,
                              text: "Go to login ?",
                              onTap: (){
                               Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginView()));
                              },
                            )
        
                          ],
                        ),
                      ),
                    ),
                  )
        
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
