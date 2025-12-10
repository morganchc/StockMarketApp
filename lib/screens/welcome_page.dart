import 'package:flutter/material.dart';
import 'package:stockmarket/screens/navigation/navigation_page.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  void initState() {
    super.initState();
    // wait for 2 seconds then go back to the main screen
    Future.delayed(const Duration(seconds: 2), () {
      // navigate to the next screen if this widgeet still exsit on the screen
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => NavigationPage()),
        // removes all previous pages
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // background with gradient
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff014B3F), Color(0xff02B195)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),

      // center text
      child: Center(
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              // first line
              TextSpan(
                text: 'Welcome to',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),

              // second line
              TextSpan(
                text: '\nTrade Sprout Pro',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
