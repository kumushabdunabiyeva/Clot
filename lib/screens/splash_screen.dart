import 'package:animate_do/animate_do.dart';
import 'package:clot_exam/colors/clot_colors.dart';
import 'package:clot_exam/screens/sign_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
   super.initState();
   Future.delayed(Duration(seconds: 1)).then((v){
    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>SignScreen()) );
   });
 
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: AppColors.purple,
        child: Center(
          child: FadeInUp(
            duration: Duration(milliseconds: 500),
            child: Image.asset('assets/images/rasm.png',height: 80,width: 175,),
          ),
        ),
      ),
    );
  }
}
