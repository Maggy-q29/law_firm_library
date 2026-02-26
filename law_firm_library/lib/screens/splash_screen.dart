import 'dart:async';
import 'package:flutter/material.dart';
import 'firm_profile_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to Profile Screen after 3 seconds
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const FirmProfileScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: 'firm_logo',
              child: Image.asset(
                'assets/orina_law_logo.png',
                width: 220,
                // Graceful error handling if the logo fails to load
                errorBuilder: (context, error, stackTrace) {
                  return const Column(
                    children: [
                      Icon(
                        Icons.account_balance,
                        size: 100,
                        color: Color(0xFF0A2342), // Primary Blue
                      ),
                      SizedBox(height: 10),
                      Text(
                        "ORINA & ORINA ADVOCATES",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0A2342),
                          fontSize: 12,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 50),
            const CircularProgressIndicator(
              color: Color(0xFFE4572E), // Brand Orange
              strokeWidth: 3,
            ),
          ],
        ),
      ),
    );
  }
}
