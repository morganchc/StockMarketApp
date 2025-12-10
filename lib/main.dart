import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:stockmarket/screens/authentication/get_started_page.dart';
import 'package:stockmarket/screens/authentication/login_page.dart';
import 'package:stockmarket/screens/navigation/navigation_page.dart';
import 'package:stockmarket/screens/authentication/signup_page.dart';
import 'package:stockmarket/screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      theme: ThemeData(fontFamily: 'Poppins'),
      routes: {
        '/': (context) => const SplashScreen(),
        '/getstartedpage': (context) => const GetStartedPage(),
        '/loginpage': (context) => const LoginPage(),
        '/signuppage': (context) => const SignupPage(),
        '/mainpage': (context) => const NavigationPage(),
      },
    );
  }
}
