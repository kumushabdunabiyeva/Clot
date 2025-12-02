import 'package:clot_exam/colors/clot_colors.dart';
import 'package:clot_exam/provider/clot_provider.dart';
import 'package:clot_exam/screens/home_screen.dart';
import 'package:clot_exam/screens/secondary_screen.dart';
import 'package:clot_exam/screens/sign_screen.dart';
import 'package:clot_exam/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context){
      return ClotProvider();
    })
  ],child: MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
       elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(
             AppColors.purple
            ),
            fixedSize: WidgetStatePropertyAll(
              Size(MediaQuery.sizeOf(context).width, 56),
            ),
          ),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0XFFFFFFFF)
)),
       home:SplashScreen()
    
    );
  }
}
