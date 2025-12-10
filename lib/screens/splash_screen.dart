import 'dart:async';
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

    // wait for 2 seconds, and go to get started page
    Timer(Duration(seconds: 2), () {
      // replace this screen with another one
      Navigator.pushReplacementNamed(context, '/getstartedpage');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // the background gradient
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff014B3F), Color(0xff027C68)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/app_logo.png',
              width: 50,
              height: 50,
            ),
            SizedBox(width: 10),
            const Text(
              'Trade Sprout',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w600,
                color: Color(0xffF2F3F3),
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
