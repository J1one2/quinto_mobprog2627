import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:quinto_labact1a/constant.dart';
import 'package:quinto_labact1a/screens/newsfeed_screen.dart';
import 'package:quinto_labact1a/widgets/custom_text.dart';
import 'package:quinto_labact1a/screens/notification_screen.dart';
import 'package:quinto_labact1a/widgets/custom_button.dart';
import 'package:quinto_labact1a/screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shadowColor: fbTextColorWhite,
        elevation: 2,

        title: CustomText(
          text: _selectedIndex == 0
              ? 'UpItUp'
              : _selectedIndex == 1
              ? 'Notification'
              : 'Profile',
          fontSize: 25.sp,
          color: fbPrimary,
          fontWeight: FontWeight.bold,
          fontFamily: 'Inter',
        ),
      ),

      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),

        children: [
          const NewsfeedScreen(),
          const NotificationScreen(),
          const ProfileScreen(),

          // Profile screen placeholder
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(
                  buttonName: 'Follow',
                  buttonType: 'elevated',
                  onPressed: () {},
                ),
                SizedBox(width: 10.w),
                CustomButton(buttonName: 'Message', onPressed: () {}),
              ],
            ),
          ),
        ],

        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: false,
        showSelectedLabels: false,
        onTap: _onTappedBar,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],

        selectedItemColor: fbPrimary,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });

    _pageController.jumpToPage(value);
  }
}
