import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_manager/data/models/user_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/snack_bar.dart';
import 'package:task_manager/ui/widget/tm_app_bar.dart';
import '../widget/photo_picker.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {

  TextEditingController emailController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final ImagePicker _imagePicker = ImagePicker();

  XFile? _selectedImage;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    UserModel user = AuthController.userModel!;
    emailController.text = user.email;
    firstNameController.text = user.firstName;
    lastNameController.text = user.lastName;
    mobileController.text = user.mobile;
    // passwordController.text = user.password; password server theke dey na karon encrypted thake.


  }


  Future<void> _pickImage() async {
    final XFile? image = await _imagePicker.pickImage(source: ImageSource.gallery); //gallery
    if(image!=null){
      _selectedImage = image;
      setState(() {

      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(),
      body: ScreenBackground(child:
      Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 70,),
                Text('Update Profile',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 30,),
                PhotoPicker(onTab: _pickImage, selectedPhoto: _selectedImage,),
                SizedBox(height: 10,),
                TextFormField(
                  controller: emailController,
                    decoration:InputDecoration(hintText: 'Email',),
                    validator: (String ? value) {
                      if (value?.trim().isEmpty??true) {
                        return "Enter Your Email";
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: firstNameController,
                    decoration:InputDecoration(
                      hintText: 'First Name',
                    ),
                    validator: (String ? value) {
                      if (value?.trim().isEmpty??true) {
                        return "Enter Your First Name";
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: lastNameController,
                    decoration:InputDecoration(
                      hintText: 'Last Name',
                    ),
                    validator: (String ? value) {
                      if (value?.trim().isEmpty??true) {
                        return "Enter Your Last Name";
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: mobileController,
                    decoration:InputDecoration(
                      hintText: 'Mobile No',
                    ),
                    validator: (String ? value) {
                      if (value?.trim().isEmpty??true) {
                        return "Enter Your Mobile No";
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: passwordController,
                    decoration:InputDecoration(
                      hintText: 'Password',
                    ),
                    //validator: (String ? value) {
                      //if (value == null || value.isEmpty) {
                      //  return "Please Enter Password";
                    //  }
                     // if(value.length<=6){
                     //   return "Enter Password More Then 6 Character";
                   //   }
                   //   return null;
                  //  }
                ),
                SizedBox(height: 10,),
            
                FilledButton(
                    onPressed: (){
                      if(_formKey.currentState!.validate()){
                        updateProfile();
                      }
                    },
                    child: Icon(
                      Icons.arrow_circle_right_outlined,
                      size: 30,)),
                SizedBox(height: 40,),
                Center(
                  child: Column(
                    children: [
                      SizedBox(height: 10,),
                      RichText(text: TextSpan(
                          text:("Have an account?  "),
                          children: [
                            TextSpan(
                                text: 'Sign In',
                                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)
                            )
                          ],
                          style: TextStyle(
                              color: Colors.black,  fontWeight: FontWeight.bold
                          )
                      )
                      )
                    ],
                  ),
                ),
            
              ],
            ),
          ),
        ),
      )
      )
    );

  }
  bool isLoading = false;
  Future<void> updateProfile()async {
    isLoading = true;
    setState(() {

    });
    Map<String, dynamic> requestBody = {
      "email": emailController.text,
      "firstName": firstNameController.text,
      "lastName": lastNameController.text,
      "mobile": mobileController.text,
      "password": passwordController.text,
    };
    if(passwordController.text.isEmpty){
      requestBody['password'] = passwordController.text;
    }

    String? encodedPhoto;
    if(_selectedImage != null ){
      List<int> bytes = await _selectedImage!.readAsBytes();
      encodedPhoto = jsonEncode(bytes);
      requestBody['photo'] = encodedPhoto;
    }
    final APIResponse response = await APICaller.postRequest(url: Urls.updateProfileUrl, body: requestBody);
    isLoading = false;
    setState(() {
    });
    if(response.isSuccess){
      UserModel model = UserModel(
          id: AuthController.userModel!.id ,
          email: emailController.text,
          firstName: firstNameController.text,
          lastName: lastNameController.text,
          mobile: mobileController.text,
          photo: encodedPhoto ?? AuthController.userModel!.photo,);

          AuthController.updateUserData(UserModel, model);
          showSnackBarMessage(context, 'Profile Updated!');
    } else{
      showSnackBarMessage(context, response.errorMessage!);
    }



  }
}


