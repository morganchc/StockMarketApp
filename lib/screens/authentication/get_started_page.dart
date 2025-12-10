import 'package:flutter/material.dart';
import 'package:stockmarket/colors/colors_app.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background50,
      // Body starts here; everything is centered
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Trade Sprout Icon and text
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/GetStartedPage1.png',
                    width: 32,
                    height: 32,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Trade Sprout',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Image in the middle
              Image.asset('assets/images/GetStartedPage2.png'),

              const SizedBox(height: 20),

              // Text
              Text(
                'Where Smart Investments Take Root',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.normal,
                ),
              ),

              const SizedBox(height: 70),

              // Login Button
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/loginpage');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen100,
                  foregroundColor: Colors.black,
                  minimumSize: Size(250, 50),
                ),

                child: const Text(
                  'Log in',
                  style: TextStyle(fontWeight: FontWeight.normal),
                ),
              ),

              const SizedBox(height: 30),

              // Signup Button
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/signuppage');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.background50,
                  foregroundColor: Colors.black,
                  minimumSize: Size(250, 50),
                  side: BorderSide(color: AppColors.primaryGreen100),
                ),

                child: const Text(
                  'Sign Up',
                  style: TextStyle(fontWeight: FontWeight.normal),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
