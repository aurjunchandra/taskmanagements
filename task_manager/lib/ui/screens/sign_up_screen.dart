import 'package:flutter/material.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/screens/forget_password_email_verify.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'forget_password_verify_otp_screen.dart';



class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}


class _SignUpScreenState extends State<SignUpScreen> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _signUpInProgress = false;

  @override
  Widget build(BuildContext context) {

    void _onTabForgetPassword(){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgetPasswordEmailVerify()));
    }
    return Scaffold(
      body: ScreenBackground(child:
      Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 150,),
                Text('Join With Us',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 30,),
                TextFormField(
                  controller: _emailController,
                    decoration:InputDecoration(hintText: 'Email',),
                    validator: (String ? value){
                      if(value == null || value.isEmpty){
                        return "Please Enter Your Email";
                      }
                      final emailRegExp = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                      if(!emailRegExp.hasMatch(value)){
                        return "Please Enter Your Valid Email";
                      }
                  },
                ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: _firstNameController,
                    decoration:InputDecoration(
                      hintText: 'First Name',
                    ),
                    validator: (String ? value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your First Name";
                      }
                      if(value.trim().length<2){
                        return "First Name must be at least 2 character";
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: _lastNameController,
                    decoration:InputDecoration(
                      hintText: 'Last Name',
                    ),
                    validator: (String ? value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your First Name";
                      }
                      if(value.trim().length<2){
                        return "Last Name must be at least 2 character";
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: _mobileController,
                    decoration:InputDecoration(
                      hintText: 'Mobile No',
                    ),
                    validator: (String ? value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your Mobile No";
                      }
                      if(value.trim().length!=11){
                        return "Enter Valid Phone Number";
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: _passwordController,
                    decoration:InputDecoration(
                      hintText: 'Password',
                    ),
                    obscureText: true,
                    validator: (String ? value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Password";
                      }
                      if(value.length<=6){
                        return "Enter Password More Then 6 Character";
                      }
                      return null;
                    }
                ),
                SizedBox(height: 10,),

                Visibility(
                  visible: !_signUpInProgress,
                  replacement: Center(child: CircularProgressIndicator()),
                  child: FilledButton(
                      onPressed: (){
                        if(_formKey.currentState!.validate()){
                          _signUp();
                        }
                        //Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgetPasswordVerifyOtpScreen()));

                      },
                      child: Icon(
                        Icons.arrow_circle_right_outlined,
                        size: 30,)),
                ),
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
      ),
    );
  }

  _clearTextField(){
    _emailController.clear();
    _firstNameController.clear();
    _lastNameController.clear();
    _mobileController.clear();
    _passwordController.clear();

  }

  Future<void> _signUp() async {
    setState(() {
      _signUpInProgress = true;
    });

    //setState(() async {
    Map<String, dynamic> requestBody = {
      "email":_emailController.text,
      "firstName":_firstNameController.text,
      "lastName":_lastNameController.text,
      "mobile":_mobileController.text,
      "password":_passwordController.text,
    };
    final APIResponse response = await APICaller.postRequest(
        url: Urls.registrationUrl,
        body: requestBody
    );

    // });
    setState(() {
      _signUpInProgress = false;
    });

    if(response.isSuccess ){
      _clearTextField();
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Registration Successful'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 5),
          ));
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.responseData['data'],),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 5),
          ));
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}



