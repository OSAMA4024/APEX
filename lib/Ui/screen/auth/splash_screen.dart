import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/Ui/screen/auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimation();
    _navigateToHome();
  }

  void _initializeAnimation() {
    // Create animation controller with 2-second duration for zoom
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // Create scale animation: from 0.5 to 1.0
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // Start zoom animation
    _animationController.forward();
  }

  _navigateToHome() async {
    // Wait 3 seconds before navigating
    await Future.delayed(const Duration(seconds: 5), () {});
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const LoginScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 1200),
        ),
      );
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// 🔹 Logo with Zoom & Hero Animation
            Image.asset('assets/images/gif4.gif', height: 300, width: 300),

            /// 🔹 Loading Indicator
            // SizedBox(
            //   width: 200,
            //   height: 4,
            //   child: LinearProgressIndicator(
            //     valueColor: const AlwaysStoppedAnimation<Color>(
            //       AppColors.highlight,
            //     ),
            //     backgroundColor: AppColors.surfaceDark,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
