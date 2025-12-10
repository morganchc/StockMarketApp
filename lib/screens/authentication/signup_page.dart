import 'package:flutter/material.dart';
import 'package:stockmarket/colors/colors_app.dart';
import 'package:stockmarket/screens/authentication/login_page.dart';

// This will be used later for validating the user's password in the 'Confirm password' field
String _password = '';
// This is for the validation of the checkbox of terms and conditions
bool _isChecked = false;
bool _notifisChecked = false;

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Form to validate all input fields
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Setting the background color
      backgroundColor: AppColors.background50,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: AppColors.textSubtitle),
      ),

      // Appbar is transparent and body extends behind appbar so the image can be displayed from the top left corner
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Fixed top-left image
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset(
              'assets/images/leaves.png',
              width: 150,
              height: 150,
              fit: BoxFit.contain,
            ),
          ),

          // Scrollable content
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                top: 100,
              ), // space for the fixed image
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    'Welcome to TradeSprout',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    'Create a TradeSprout Account\nand begin investing.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.normal,
                      color: Color(0xFF6A7676),
                    ),
                  ),
                  const SizedBox(height: 50),

                  // Form starts here
                  Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildInputField('USERNAME', (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a username';
                          }
                          return null;
                        }),
                        const SizedBox(height: 20),
                        _buildInputField('EMAIL', (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter an email';
                          }
                          if (!value.contains('@')) {
                            return 'Enter a valid email';
                          }
                          return null;
                        }),
                        const SizedBox(height: 20),
                        _buildInputField('PHONE NUMBER', (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a phone number';
                          }
                          return null;
                        }),
                        const SizedBox(height: 20),
                        _buildInputField('PASSWORD', (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a password';
                          }
                          _password = value;
                          return null;
                        }, obscureText: true),
                        const SizedBox(height: 20),
                        _buildInputField('CONFIRM PASSWORD', (value) {
                          if (value != _password) {
                            return 'Passwords do not match';
                          }
                          return null;
                        }, obscureText: true),
                        Row(
                          children: [
                            Checkbox(
                              value: _isChecked,
                              onChanged: (bool? newValue) {
                                setState(() {
                                  _isChecked = newValue ?? false;
                                });
                              },
                              // Change border & check color
                              side: const BorderSide(
                                color: AppColors.primaryGreen300,
                                width: 2,
                              ),
                              activeColor: AppColors.primaryGreen100,
                              checkColor: AppColors.primaryGreen600,
                            ),
                            const Expanded(
                              child: Text(
                                'ACCEPT TERMS AND CONDITIONS',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textTitle,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Checkbox(
                              value: _notifisChecked,
                              onChanged: (bool? newValue) {
                                setState(() {
                                  _notifisChecked = newValue ?? false;
                                });
                              },
                              // Change border, filled and check color
                              side: const BorderSide(
                                color: AppColors.primaryGreen300,
                                width: 2,
                              ),
                              activeColor: AppColors.primaryGreen100,
                              checkColor: AppColors.primaryGreen600,
                            ),
                            const Expanded(
                              child: Text(
                                'RECEIVE EMAIL NOTIFICATIONS',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textTitle,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),
                        ElevatedButton(
                          onPressed:
                              _isChecked
                                  ? () {
                                    if (_formKey.currentState!.validate()) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => const LoginPage(),
                                        ),
                                      );
                                    }
                                  }
                                  : null, // Disables the button if checkbox is not checked
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen100,
                            foregroundColor: Colors.black,
                            minimumSize: const Size(250, 50),
                          ),
                          child: const Text(
                            'Sign Up',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                        const SizedBox(height: 40), // Bottom padding
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // This widget helps validate per input field that the user has typed their username, email, phone number, password and confirmed password before signing up
  Widget _buildInputField(
    String hint,
    String? Function(String?) validator, {
    bool obscureText = false,
  }) {
    return SizedBox(
      width: 350,
      height: 50,
      child: TextFormField(
        obscureText: obscureText,
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFF2F3F3),
          hintText: hint,
          hintStyle: const TextStyle(
            fontSize: 12,
            fontFamily: 'Poppins',
            color: Color(0xFF6A7676),
          ),
          enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12.0)),
            borderSide: BorderSide(color: Color(0xFF6A7676)),
          ),
        ),
        validator: validator,
      ),
    );
  }
}
