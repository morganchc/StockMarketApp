import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // key to identify the Form and access its state
  final _loginformKey = GlobalKey<FormState>();

  // Controlelrs
  final TextEditingController _usernameController =
      TextEditingController();
  final TextEditingController _passwordController =
      TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    // Dispose controllers
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Function called when login button is pressed
  void _tryLogin() {
    // Test
    if (_loginformKey.currentState!.validate()) {
      // If all are valid, navigate to MainPage (use route)
      Navigator.pushReplacementNamed(context, '/mainpage');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background color for the whole page
      backgroundColor: Color(0xFFF2F3F3),

      // App bar for the back button with a transparent background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Color(0xFF9EA8A8)),
      ),

      // top left corner leaf decoration
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset('assets/images/loginpage2.png'),
          ),

          // Main content area wrapped with safe area
          SafeArea(
            // scroallable
            child: SingleChildScrollView(
              // The two line of welcome text
              // Align the two text to the centre
              child: Form(
                key: _loginformKey,
                child: Center(
                  child: Column(
                    children: [
                      // column 1: Welcome texts together
                      Column(
                        // Align the 'welcome back' and 'get you logined in' to the left
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Welcome back to Trade \nSprout",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Let's get you logged in!",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: Color(0xff6A7676),
                            ),
                          ),
                          SizedBox(height: 15),
                        ],
                      ),

                      Center(
                        child: Image.asset(
                          'assets/images/loginpage1.png',
                        ),
                      ),

                      // column 2: The rest of the widgets (textbox and login button)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30.0,
                        ),
                        child: Column(
                          children: [
                            // Username textbox
                            TextFormField(
                              controller: _usernameController,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    12,
                                  ),
                                ),

                                hintText: "USERNAME",
                                hintStyle: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF859292),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your username';
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 25),

                            // Password textbox
                            TextFormField(
                              controller: _passwordController,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    12,
                                  ),
                                ),
                                hintText: 'Password',
                                hintStyle: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF859292),
                                ),
                              ),
                              obscureText: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a password';
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 25),

                            // Confirm password textboc
                            TextFormField(
                              controller: _confirmPasswordController,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    12,
                                  ),
                                ),
                                hintText: 'CONFIRM PASSWORD',
                                hintStyle: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF859292),
                                ),
                              ),
                              obscureText: true,
                              validator: (value) {
                                if (value !=
                                    _passwordController.text) {
                                  return 'Passwords do not match';
                                }
                                return null;
                              },
                            ),

                            // Forgot password button
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {},
                                child: Text(
                                  'FORGOT PASSWORD',
                                  style: TextStyle(
                                    color: Color(0xFF000000),
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),

                            // Login Button
                            SizedBox(
                              width: 270,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: _tryLogin,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFFB0E892),
                                ),
                                child: Text(
                                  'Login',
                                  style: TextStyle(
                                    color: Color(0xFF000000),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
