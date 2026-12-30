import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:swift_plate/domain/constants/app_colors.dart';
import 'package:swift_plate/view/onboarding/on_boarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      
      Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnBoardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Center(child: Image.asset('assets/images/swiftplate_logo.png')),
    );
  }
}
