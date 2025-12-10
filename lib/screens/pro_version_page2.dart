import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:stockmarket/screens/pro_step_progress_bar.dart';
import 'package:stockmarket/screens/welcome_page.dart';

class ProVersionPage2 extends StatelessWidget {
  final int selectedPlanIndex;

  // receive the selected plan from page1
  const ProVersionPage2({super.key, required this.selectedPlanIndex});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF2F3F3),
      // App bar
      appBar: AppBar(
        leading: BackButton(color: Color(0xFF9EA8A8)),
        // show user step 2
        title: const StepProgressBar.standard(currentStep: 2),
        backgroundColor: Colors.transparent,
        elevation: 1,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Title
              Text(
                'Billing Address',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 30),

              // subtitle
              Text(
                'All plans come with a 30 day \nmoney-back guarantee',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff9EA8A8),
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 20),

              // selected plan
              Text(
                'Selected Plan:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff1A1E1E),
                ),
              ),

              SizedBox(height: 10),

              // Selected plan card according to page1 selection
              if (selectedPlanIndex == 0)
                planCard('Monthly', '\$6,85', '/mo'),
              if (selectedPlanIndex == 1)
                planCard('Annual', '\$75,85', '/yr'),

              SizedBox(height: 40),

              // Input fields
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    // left side: Name + Card Number
                    Expanded(
                      flex: 3, // Takes 3/4 space of the row
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name
                          Text(
                            'Name on Card',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1A1E1E),
                            ),
                          ),
                          SizedBox(height: 5),
                          SizedBox(
                            height: 55,
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    8,
                                  ),
                                ),
                                hintText: 'Name',
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF859292),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 25),

                          // Card no
                          Text(
                            'Card Number',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1A1E1E),
                            ),
                          ),
                          SizedBox(height: 5),
                          SizedBox(
                            height: 55,
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    8,
                                  ),
                                ),
                                hintText: '0000 0000 0000 0000',
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF859292),
                                ),
                                prefixIcon: Padding(
                                  padding: EdgeInsets.all(12),
                                  child: SvgPicture.asset(
                                    'assets/icons/logos--mastercard.svg',
                                    height: 20,
                                    width: 20,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                prefixIconConstraints: BoxConstraints(
                                  minWidth: 40,
                                  minHeight: 20,
                                ),
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 8,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 16),

                    // Right side: Expiry and Cvv
                    Expanded(
                      flex: 1, // takes 1/4 space
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Expiry
                          Text(
                            'Expiry',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1A1E1E),
                            ),
                          ),
                          SizedBox(height: 5),
                          SizedBox(
                            height: 55,
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    8,
                                  ),
                                ),
                                hintText: 'MM/YY',
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF859292),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 25),

                          // Cvv
                          Text(
                            'CVV',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1A1E1E),
                            ),
                          ),
                          SizedBox(height: 5),
                          SizedBox(
                            height: 55,
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    8,
                                  ),
                                ),
                                hintText: '000',
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF859292),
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

              // Button
              Padding(
                padding: const EdgeInsets.all(40),
                child: SizedBox(
                  width: 255,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF027C68),
                      foregroundColor: Color(0xFFE7E9E9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WelcomePage(),
                        ),
                      );
                    },
                    child: Text(
                      'Activate Account',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== Widget ============================

// To show the corresponding plan according to the selected plan at page1
Widget planCard(String title, String price, String time) {
  return SizedBox(
    height: 80,
    width: 260,
    child: Container(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/pro_version2.png'),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w400,
              color: Color(0xffF2F3F3),
            ),
          ),
          Row(
            children: [
              Text(
                price,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Color(0xffF2F3F3),
                ),
              ),
              Text(
                time,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: Color(0xffF2F3F3),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
