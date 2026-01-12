import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hungry/core/Network/api_error.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/views/signup_view.dart';
import 'package:hungry/root.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_textfield.dart';

import '../../../shared/custom_snackBar.dart';
import '../widgets/custom_button.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    final GlobalKey <FormState> formKey=GlobalKey <FormState>();

    bool isLoading =false;
    AuthRepo authRepo=AuthRepo();

    Future<void>login()async{

      if(formKey.currentState!.validate()){
        try{ setState(() {
          isLoading=true;
        });
          final user=  await authRepo.login(emailController.text.trim()
              , passwordController.text.trim());
          if(user !=null){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>Root()));
          }
          setState(() {
            isLoading=false;
          });
        }catch(e){
          setState(() {
            isLoading=false;
          });
          String errorMsg='error in login';
          if(e is ApiError){
            errorMsg=e.message;
          }
          ScaffoldMessenger.of(context).showSnackBar(
              customSnack(errorMsg));

        }
      }


    }
    void initState(){
      emailController.text='Sonic3@gmail.com';
      passwordController.text='123456789';
    }

    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Gap(200),
                  SvgPicture.asset('assets/logo/logo.svg',color: AppColors.primaryColor,),
                  Gap(20),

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
                      child: Column(children: [
                        Gap(70),
                        CustomTextfield(
                          hint: 'email',
                          isPassword: false,
                          controller: emailController,
                        ),
                        Gap(30),
                        CustomTextfield(
                          hint: 'password',
                          isPassword: true,
                          controller: passwordController,
                        ),
                        Gap(30),
                        isLoading?CupertinoActivityIndicator(color: Colors.white,):
                        CustomAuthButton(text: "login",
                          onTap: login,
                        ),Gap(30),
                        CustomAuthButton(
                          textColor: Colors.white,
                          color: Colors.transparent,
                          text: "Go to signup ?",
                          onTap: (){
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignupView()));
                          },
                        ),
                        Gap(10),
                        TextButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Root()));
                        }, child: Text('continue as a guest ?',style: TextStyle(color: Colors.white),
                        ))
                      ],),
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
