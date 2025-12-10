import 'package:flutter/material.dart';
import 'package:stockmarket/colors/colors_app.dart';

class AccountSettings extends StatelessWidget {
  const AccountSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Title of Screen
      appBar: AppBar(
        backgroundColor: AppColors.primaryGreen400,
        elevation: 0,
        leading: BackButton(color: AppColors.textSubtitle),
        centerTitle: true,
        title: const Text(
          'Account Settings',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),

      backgroundColor: AppColors.background100,
      // Profile picture and name
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/images/user image - unsplash image.png',
                    width: 70,
                    height: 70,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 50),
                  Text(
                    'Jane Doe',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textTitle,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
              // Menu items
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    // Personal Data ListTile
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.person_2_outlined,
                        color: AppColors.textHeading,
                        size: 25,
                      ),
                      title: Text(
                        'Personal Data',
                        style: TextStyle(
                          color: AppColors.textTitle,
                          fontSize: 16,
                        ),
                      ),
                      onTap: () {},
                    ),
                    const SizedBox(height: 18),
                    // Privacy and Security ListTile
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.lock_outlined,
                        color: AppColors.textHeading,
                        size: 25,
                      ),
                      title: Text(
                        'Privacy and Security',
                        style: TextStyle(
                          color: AppColors.textTitle,
                          fontSize: 16,
                        ),
                      ),
                      onTap: () {},
                    ),
                    const SizedBox(height: 18),
                    // Receive Notification Alerts ListTile
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.notifications_outlined,
                        color: AppColors.textHeading,
                        size: 25,
                      ),
                      trailing: Icon(
                        Icons.toggle_off,
                        color: AppColors.primaryGreen400,
                        size: 40,
                      ),
                      title: Text(
                        'Receive Notification Alerts',
                        style: TextStyle(
                          color: AppColors.textTitle,
                          fontSize: 16,
                        ),
                      ),
                      onTap: () {},
                    ),

                    const SizedBox(height: 18),
                    // Wallet ListTile
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.wallet_outlined,
                        color: AppColors.textHeading,
                        size: 25,
                      ),
                      title: Text(
                        'Wallet',
                        style: TextStyle(
                          color: AppColors.textTitle,
                          fontSize: 16,
                        ),
                      ),
                      onTap: () {},
                    ),

                    const SizedBox(height: 18),
                    // Feedback Rating ListTile
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.rate_review_outlined,
                        color: AppColors.textHeading,
                        size: 25,
                      ),
                      title: Text(
                        'Feedback Rating',
                        style: TextStyle(
                          color: AppColors.textTitle,
                          fontSize: 16,
                        ),
                      ),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
