import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/screens/forget_password_email_verify.dart';
import 'package:task_manager/ui/screens/main_nav_holder_screen.dart';
import 'package:task_manager/ui/screens/sign_up_screen.dart';
import 'package:task_manager/ui/widget/screen_background.dart';

import '../../data/models/user_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _signInProgress = false;

  @override
  Widget build(BuildContext context) {

    void _onTabSignUp(){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUpScreen()));
    }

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
                Text('Get Started With',
                style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 30,),
                TextFormField(
                  controller: _emailController,
                  decoration:InputDecoration(
                    hintText: 'Email',
                  ),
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

                FilledButton(
                    onPressed: (){
                      if(_formKey.currentState!.validate()){
                        _signIn();
                      }

                    },
                        child: Icon(
                          Icons.arrow_circle_right_outlined,
                    size: 30,)),
                SizedBox(height: 40,),
                Center(
                  child: Column(
                    children: [
                      TextButton(onPressed: _onTabForgetPassword, child: Text('Forget password? ')),
                      SizedBox(height: 10,),
                      RichText(text: TextSpan(
                          text:("Don't have an account?  "),
                          children: [
                            TextSpan(
                                text: 'Sign Up',
                                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                              recognizer: TapGestureRecognizer()..onTap = _onTabSignUp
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
    _passwordController.clear();

  }

  Future<void> _signIn() async {
    setState(() {
      _signInProgress = true;
    });

    //setState(() async {
    Map<String, dynamic> requestBody = {
      "email":_emailController.text,
      "password":_passwordController.text,
    };
    final APIResponse response = await APICaller.postRequest(
        url: Urls.loginUrl,
        body: requestBody
    );

    // });
    setState(() {
      _signInProgress = true;
    });

    if(response.isSuccess ){

      UserModel model = UserModel.fromJson(response.responseData['data']);
      String accessToken = response.responseData['token'];
      await AuthController.saveUserData(model, accessToken);

      _clearTextField();
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login Successful'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 5),
          ),

      );

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MainNavHolderScreen()));

    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.responseData['data']),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 5),
          ));
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}


