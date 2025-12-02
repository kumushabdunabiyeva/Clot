import 'package:clot_exam/colors/clot_colors.dart';
import 'package:clot_exam/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SignScreen extends StatelessWidget {
  const SignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 45),
            Text(
              'Sign in',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 32,
              ),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                fillColor: AppColors.grey,
                filled: true,
                hintText: 'Email Address',
                hintStyle: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
            onPressed: () { Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>HomeScreen(),
                                ),
                              );},
            child: Text('Continue', style: TextStyle(color: Colors.white)),
                        ),
            SizedBox(height: 16),
            Row(
              children: [
                Text(
                  'Dont have an Account ? ',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w100,
                  ),
                ),
                Text(
                  'Create One',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
            SizedBox(height: 70),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(AppColors.grey),
              ),
              onPressed: () {},
              child: Row(
                children: [
                  SizedBox(width: 5),
                  SvgPicture.asset('assets/icons/apple.svg'),
                  SizedBox(width: 55),
                  Text(
                    'Continue  With  Apple',
                    style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(AppColors.grey),
              ),
              onPressed: () {},
              child: Row(
                children: [
                  SizedBox(width: 5),
                  SvgPicture.asset('assets/icons/google.svg'),
                  SizedBox(width: 55),
                  Text(
                    'Continue  With  Google',
                    style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
           
               ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(AppColors.grey),
                ),
                onPressed: () {},
                child: Row(
                  children: [
                    SizedBox(width: 5),
                    SvgPicture.asset('assets/icons/facebook.svg'),
                    SizedBox(width: 55),
                    Text(
                      'Continue  With Facebook',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            
          ],
        ),
      ),
    );
  }
}
