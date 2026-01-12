import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry/core/Network/api_error.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/data/user_model.dart';
import 'package:hungry/features/auth/views/login_view.dart';
import 'package:hungry/shared/custom_button.dart';
import 'package:hungry/shared/custom_snackBar.dart';
import '../../../shared/custom_text.dart';
import '../widgets/custom_user_txt.dart';
import 'package:image_picker/image_picker.dart';
class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
 final TextEditingController _name=TextEditingController();
 final TextEditingController _email=TextEditingController();
 final TextEditingController _address=TextEditingController();
 final TextEditingController _visa=TextEditingController();
 UserModel? userModel;
 bool isLoading=false;
 AuthRepo authRepo=AuthRepo();
 bool isGuest=false;
 Future<void>autoLogin()async{
   final user=await authRepo.autoLogin();
setState(() {
  isGuest=authRepo.isGuest;
  if(user!=null){
    setState(() {
      userModel=user;
    });
  }
});
 }

 ///logout
  Future<void>logout()async{
    await authRepo.logout();
    await Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context)=>LoginView()));
  }
 ///getProfile
 Future<void>getProfileData()async{
   try{
     final user=await authRepo.getProfileData();
     setState(() {
       userModel=user;
     });
   }catch(e){
     String errorMsg='error in profile';
     if(e is ApiError){
       errorMsg=e.message;
     }ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
   }
 }
 ///updateProfile
Future<void>updateProfileData()async{
  try{
setState(() {
  isLoading=true;
});
  final user=await authRepo.updateProfileData(
      name: _name.text.trim(),
      email: _email.text.trim(),
      address: _address.text.trim(),
      visa: _visa.text.trim(),
  imagePath:selectedImage
  );

  ScaffoldMessenger.of(context).showSnackBar(customSnack('profile updated successfully'));
  setState(() {
    userModel=user;
  });
setState(() {
  isLoading=false;
});
await getProfileData();
  }catch(e){
    String errorMsg='error in profile';
    if(e is ApiError){
      errorMsg=e.message;
    }ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
  }
}
 ///pickImage
 String? selectedImage;
 Future<void>pickImage()async{
   final pickedImage=await ImagePicker().pickImage(source: ImageSource.gallery);
   if(pickedImage!=null){
     setState(() {
       selectedImage=pickedImage.path;
     });
   }
 }
  @override
  void initState(){
   autoLogin();
   getProfileData().then((v){

       _name.text=userModel?.name.toString()??'maya';
       _email.text=userModel?.email.toString()??'maya@gmail.com';
       _address.text=userModel?.address==null?'mansoura':userModel!.address!;


   });

    super.initState();


  }
  @override
  Widget build(BuildContext context) {
if(!isGuest){
  return Scaffold(backgroundColor: AppColors.primaryColor,
    appBar:
    AppBar(

      actions: [Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Icon(Icons.settings,color: Colors.white,),
      )],
      backgroundColor:AppColors.primaryColor,
      leading: RefreshIndicator(
        displacement: 70,
        color: Colors.white,
        backgroundColor: AppColors.primaryColor,
        onRefresh: ()async{
          await getProfileData();
        },
        child: GestureDetector(
            onTap: (){
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back,color: Colors.white,)),
      ),
    ),
    body: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            ///image
            Center(
                child: Container(
                    height: 120,
                    width: 120,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      image:
                      DecorationImage(
                          image: FileImage(File(selectedImage??''))),

                      border: Border.all(width: 3,color: Colors.white),
                      color: Colors.grey.shade400,

                    ),
                    clipBehavior: Clip.antiAlias,
                    child: selectedImage!=null?
                    Image.file(File(selectedImage!),fit: BoxFit.cover,):
                    ( userModel?.image!=null&&userModel!.image!.isNotEmpty)?
                    Image.network(userModel!.image!,fit: BoxFit.cover,
                      errorBuilder: (context,err,builder)=>Icon(Icons.person),):
                    Icon(Icons.person)
                )
            ),
            Gap(30),
            CustomButton(
              onTap:pickImage,
              width: 150,height:40, text: 'Add image',radius: 40,color: AppColors.primaryColor,),
            CustomUserTxt(label: 'name', controller: _name,),Gap(25),
            CustomUserTxt(label: 'email', controller: _email,),Gap(25),
            CustomUserTxt(label: 'address', controller: _address,),Gap(25),
            Divider(),Gap(25),
            userModel?.visa==null?
            CustomUserTxt(label: 'Add visa card', controller: _visa,):
            ListTile(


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
                  text: userModel?.visa??'**** **** ****',
                  color: Colors.white,
                ),
                trailing:CustomText(text: 'Default',color: Colors.white,)
            ),




          ],
        ),
      ),
    ),
    bottomSheet: Container(

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          isLoading?CupertinoActivityIndicator():
          GestureDetector(
            onTap: updateProfileData,
            child: Container(

              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 30),
              decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(30)
              ),
              child: Row(
                children: [
                  CustomText(text: 'Edit profile',color: Colors.white),
                  Icon(CupertinoIcons.pencil,color: Colors.white,)
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: logout,
            child: Container(

              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 30),
              decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primaryColor),
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30)
              ),
              child: Row(
                children: [
                  CustomText(text: 'Log out',color: AppColors.primaryColor),
                  Icon(Icons.logout,color: AppColors.primaryColor,)
                ],
              ),
            ),
          ),
        ],
      ),
      height: 120,
      decoration: BoxDecoration(
          color: Colors.white
      ),
    ),

  );}else if(isGuest){
  return Text('guest mode');
}return SizedBox();
  }
}
