import 'package:flutter/material.dart';
import 'package:stockmarket/colors/colors_app.dart';
import 'package:stockmarket/screens/authentication/get_started_page.dart';
import 'package:stockmarket/services/location_service.dart';
import 'package:stockmarket/widgets/trending_stocks_widget.dart';
import 'package:stockmarket/screens/account_settings.dart';

import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/vaadin.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconify_flutter/icons/jam.dart';
import 'package:stockmarket/widgets/watchlist_widget.dart';
import 'package:stockmarket/widgets/holdings_widget.dart';
import 'package:stockmarket/screens/pro_version_page1.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// User location
class _HomePageState extends State<HomePage> {
  String? userCountry;
  String? userCity;

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  Future<void> _initLocation() async {
    try {
      final location =
          await LocationService.getCurrentLocationDetails();
      setState(() {
        userCountry = location?.country;
        userCity = location?.city;
      });
    } catch (e) {
      print('Location error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Drawer menu
      drawer: _DrawerMenu(
        userCity: userCity,
        userCountry: userCountry,
      ),
      appBar: const _HomeAppBar(),

      backgroundColor: AppColors.background100,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Portfolio Header Box
              const _PortfolioHeaderBox(),

              // Withdraw, Deposit, Transactions button
              const _SquaredButtons(),
              // Trending Stocks Widget
              const TrendingStocksWidget(),
              // Watchlist Widget
              const WatchlistWidget(),
              // User's Holdings
              const YourHoldings(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// Drawer menu class
class _DrawerMenu extends StatelessWidget {
  final String? userCity;
  final String? userCountry;

  const _DrawerMenu({this.userCity, this.userCountry});

  @override
  Widget build(BuildContext context) {
    final locationText =
        (userCity != null && userCountry != null)
            ? '$userCity, $userCountry'
            : 'Location';
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: AppColors.primaryGreen400,
            ),
            child: SizedBox.expand(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Settings',
                    style: TextStyle(
                      color: AppColors.background50,
                      fontSize: 24,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Hello, welcome to Trade Sprout!',
                    style: TextStyle(
                      color: AppColors.background50,
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Main menu items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ListTile(
                  leading: Icon(
                    Icons.account_circle_outlined,
                    color: AppColors.primaryGreen400,
                  ),
                  title: Text(
                    'Account',
                    style: TextStyle(
                      color: AppColors.primaryGreen400,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AccountSettings(),
                      ),
                    );
                  },
                ),

                // Location ListTile
                ListTile(
                  leading: Icon(
                    Icons.location_on_outlined,
                    color: AppColors.primaryGreen400,
                  ),
                  title: Text(
                    locationText,
                    style: TextStyle(
                      color: AppColors.primaryGreen400,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {},
                ),

                // Pro Version ListTile
                ListTile(
                  title: Container(
                    decoration: BoxDecoration(
                      // Create a gradient background for pro version button
                      borderRadius: BorderRadius.circular(8),
                      gradient: LinearGradient(
                        begin: Alignment.bottomLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primaryGreen400,
                          AppColors.primaryGreen300,
                          AppColors.primaryGreen200,
                          AppColors.primaryGreen100,
                        ],
                      ),
                    ),
                    child: ListTile(
                      title: Text(
                        'Pro Version - Upgrade Now!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      leading: Image.asset(
                        'assets/images/GetStartedPage1.png',
                        width: 20,
                        height: 20,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProVersionPage1(),
                      ),
                    );
                  },
                ),

                // Website ListTile
                ListTile(
                  leading: Icon(
                    Icons.public,
                    color: AppColors.primaryGreen400,
                  ),
                  title: Text(
                    'Visit Website',
                    style: TextStyle(
                      color: AppColors.primaryGreen400,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () async {
                    const url =
                        'https://eloquent-shortbread-38f837.netlify.app/';
                    final uri = Uri.parse(url);

                    if (await canLaunchUrl(uri)) {
                      await launchUrl(
                        uri,
                        mode: LaunchMode.externalApplication,
                      );
                    } else {
                      debugPrint('Could not launch website');
                    }
                  },
                ),

                // Log out ListTile
                ListTile(
                  leading: Icon(
                    Icons.logout_outlined,
                    color: Colors.redAccent,
                  ),
                  title: Text(
                    'Log out',
                    style: TextStyle(
                      color: AppColors.primaryGreen400,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const GetStartedPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// AppBar with customized title and icon
class _HomeAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const _HomeAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primaryGreen400,
      elevation: 0,
      iconTheme: const IconThemeData(color: AppColors.accentPurple50),

      centerTitle: false,
      title: Padding(
        padding: const EdgeInsets.only(left: 30.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/GetStartedPage1.png',
              width: 28,
              height: 28,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Trade Sprout',
              style: TextStyle(
                color: AppColors.accentPurple50,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),

      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none),
          onPressed: () {},
        ),
      ],
    );
  }
}

// Portfolio Header Box
class _PortfolioHeaderBox extends StatelessWidget {
  const _PortfolioHeaderBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(30),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primaryGreen500,
            AppColors.primaryGreen400,
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),

      // Content inside the header box
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side: Portfolio value and percentage
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Portfolio Value',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
              // Portfolio value and percentage
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  // Portfolio value
                  Text(
                    '\$12,345.67',
                    style: TextStyle(
                      color: Color(0xFFE7E9E9),
                      fontSize: 20,
                    ),
                  ),

                  SizedBox(width: 5),

                  // Percentage
                  Baseline(
                    baselineType: TextBaseline.alphabetic,
                    baseline: 20,
                    child: Text(
                      '+4.5%',
                      style: TextStyle(
                        color: Color(0xff5AB927),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Right side: Investment goal
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Investment Goal Text
              Text(
                'Investment \nGoal',
                style: TextStyle(color: Colors.white, fontSize: 16),
                textAlign: TextAlign.center,
              ),

              // Circle with percentage
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 60,
                    height: 60,
                    child: CircularProgressIndicator(
                      value: 0.65,
                      backgroundColor: Color(0xffFFEDA3),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xffCC3399),
                      ),
                      strokeWidth: 8,
                    ),
                  ),
                  Text(
                    '75%',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Withdraw, Deposit, Transactions buttons
class _SquaredButtons extends StatelessWidget {
  const _SquaredButtons();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        //  w i t h d r a w
        Column(
          children: [
            SizedBox(
              width: 60,
              height: 60,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Center(
                  child: Transform.rotate(
                    angle: 3.1416,
                    child: Iconify(
                      Vaadin.money_withdraw,
                      size: 34,
                      color: Color(0xff027C68),
                    ),
                  ),
                ),
                // child: Text("Withdraw"),
              ),
            ),
            Text(
              'Withdraw',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(width: 55),
        //  d e p o s i t
        Column(
          children: [
            SizedBox(
              width: 60,
              height: 60,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Color(0xff027C68),
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/icons/ph--hand-deposit-fill.svg',
                    width: 34,
                    height: 34,
                    colorFilter: ColorFilter.mode(
                      Color(0xff027C68),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                // child: Text("Withdraw"),
              ),
            ),
            Text(
              'Deposit',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(width: 55),
        // t r a n s a c t i o n
        Column(
          children: [
            SizedBox(
              width: 60,
              height: 60,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Color(0xff027C68),
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Center(
                  child: Iconify(
                    Jam.document_f,
                    size: 34,
                    color: Color(0xff027C68),
                  ),
                ),
                // child: Text("Withdraw"),
              ),
            ),
            Text(
              'Transactions',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
