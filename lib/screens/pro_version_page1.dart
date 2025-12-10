import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/services.dart';
import 'package:stockmarket/screens/pro_version_page2.dart';
import 'package:stockmarket/screens/pro_step_progress_bar.dart';

class ProVersionPage1 extends StatefulWidget {
  const ProVersionPage1({super.key});

  @override
  State<ProVersionPage1> createState() => _ProVersionPage1State();
}

class _ProVersionPage1State extends State<ProVersionPage1> {
  // To save which plan is selected (0 = Monthly, 1 = Annual)
  int selectedPlanIndex = 1;

  @override
  Widget build(BuildContext context) {
    // get screen width
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Color(0xFFF2F3F3),
      // app bar
      appBar: AppBar(
        leading: BackButton(color: Color(0xFF9EA8A8)),
        title: StepProgressBar.standard(currentStep: 1),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),

      body: SingleChildScrollView(
        // makes everything scrollable
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Upgrade box 'Upgrade your account...'
            Container(
              width: screenWidth,
              height: screenWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                image: DecorationImage(
                  image: AssetImage('assets/images/pro_version.png'),
                  fit: BoxFit.cover,
                ),
              ),
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: RichText(
                  // Allow mix text styles in a paragraph
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                    children: const [
                      TextSpan(text: 'Upgrade your \naccount to \n'),
                      TextSpan(
                        text: 'Trade Sprout Pro \n',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      TextSpan(text: 'and Unlock Exclusive Features'),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50),

            // Feature box row
            SizedBox(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  FeatureBox(
                    text: 'Downloadable Earning Reports',
                    iconName: 'assets/icons/mdi--chart-finance.svg',
                  ),
                  FeatureBox(
                    text: 'Investment Tutorials',
                    iconName: 'assets/icons/mynaui--video-solid.svg',
                  ),
                  FeatureBox(
                    text: 'AI Smart Recommendations',
                    iconName: 'assets/icons/hugeicons--ai-idea.svg',
                  ),
                  FeatureBox(
                    text:
                        'Unlimited Access to Trade Sprout Community',
                    iconName:
                        'assets/icons/fluent--people-team-28-filled.svg',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),

            // Selected plan
            const Text(
              'Select Your Plan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 25),
            Text(
              'All plans come with a 30 day money-\nback guarantee',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xff9EA8A8),
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                // Monthly PLan
                Expanded(
                  child: PlanBox(
                    title: 'Monthly Premium',
                    price: '\$6,85',
                    time: 'per month',
                    selected: selectedPlanIndex == 0,
                    onTap: () {
                      setState(() {
                        selectedPlanIndex = 0;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                // Annual plan
                Expanded(
                  child: PlanBox(
                    title: 'Annual Premium',
                    price: '\$75,85',
                    time: 'per Year',
                    selected: selectedPlanIndex == 1,
                    onTap: () {
                      setState(() {
                        selectedPlanIndex = 1;
                      });
                    },
                  ),
                ),
              ],
            ),

            // billig button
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
                        builder:
                            (context) => ProVersionPage2(
                              selectedPlanIndex: selectedPlanIndex,
                            ),
                      ),
                    );
                  },
                  child: Text(
                    'Billing',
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
    );
  }
}

// ====================== Widget ============================

// pro feature row
// A box that show icon + text
class FeatureBox extends StatelessWidget {
  final String iconName;
  final String text;

  const FeatureBox({
    super.key,
    required this.text,
    required this.iconName,
  });

  @override
  Widget build(BuildContext context) {
    final gradient = LinearGradient(
      colors: [Color(0xff014B3F), Color(0xff02B195)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Container(
      width: 150,
      height: 150,
      // space outside the box
      margin: EdgeInsets.only(right: 12),
      // color of the box
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
      ),
      // design inside the box
      child: Container(
        margin: EdgeInsets.all(1.5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Icon
              // Circle
              Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: gradient,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(1.5),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    // Icon
                    child: ShaderMask(
                      shaderCallback:
                          (bounds) => gradient.createShader(
                            Rect.fromLTWH(
                              0,
                              0,
                              bounds.width,
                              bounds.height,
                            ),
                          ),
                      blendMode: BlendMode.srcIn,
                      child: SvgPicture.asset(
                        iconName,
                        width: 10,
                        height: 10,
                      ),
                    ),
                  ),
                ),
              ),
              // Text
              Text(
                text,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff1A1E1E),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// monthly and annual plan box
class PlanBox extends StatelessWidget {
  final String title; // "Monthly Premium"
  final String price; // "$6.85"
  final String time; // "per month"
  final bool selected; // selected or not
  final VoidCallback onTap; // what happens when tap

  const PlanBox({
    super.key,
    required this.title,
    required this.price,
    required this.time,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // call the function when tap
      child: Container(
        height: 200,

        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff027C68),
              Color(0xffCF92BB),
              Color(0xffF6ECC2),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.all(1.5),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color:
                selected
                    ? Color(0xff027C68)
                    : Colors.white, // green if selected
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: selected ? Colors.white : Color(0xff1A1E1E),
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 20),
              Text(
                price,
                style: TextStyle(
                  color: selected ? Colors.white : Color(0xff1A1E1E),
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                ),
              ),
              Text(
                time,
                style: TextStyle(
                  color: selected ? Colors.white : Color(0xff1A1E1E),
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
