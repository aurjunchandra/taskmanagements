import 'package:flutter/material.dart';
import 'package:task_manager/ui/screens/login_page.dart';
import 'package:task_manager/ui/screens/main_nav_holder_screen.dart';
import 'package:task_manager/ui/screens/sign_up_screen.dart';
import 'package:task_manager/ui/screens/splash_screen.dart';
import 'package:task_manager/ui/screens/update_profile_screen.dart';

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});
  static GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:ThemeData(
        textTheme: TextTheme(
          titleLarge: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w600,
          )
        ),
        colorSchemeSeed: Colors.green,
        inputDecorationTheme:InputDecorationTheme(
        fillColor: Colors.white,
        filled: true,
        hintStyle: TextStyle(
            color: Colors.grey),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none
        ),

      ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: Colors.green[600],
            fixedSize: Size.fromWidth(double.maxFinite),
            padding: EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            )
          )
        )
      ),
      home: SplashScreen(),
      initialRoute: '/SplashScreen',
      routes: {
        '/SplashScreen' :(context)=> SplashScreen(),
        '/Login' :(context)=> LoginPage(),
        '/SignUp' :(context)=> SignUpScreen(),
        '/NavBar' :(context)=> MainNavHolderScreen(),
        '/UpdateProfile' :(context)=> UpdateProfileScreen(),

      },
    );
  }
}
