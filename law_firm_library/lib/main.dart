import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'screens/home_screen.dart';
import 'screens/rtbf_screen.dart';
import 'screens/directory_screen.dart';
import 'screens/report_screen.dart'; // Ensure this file exists in your screens folder

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LawsApp());
}

class LawsApp extends StatelessWidget {
  const LawsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orina Law Library',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A2342),
          primary: const Color(0xFF0A2342),
          secondary: const Color(0xFFE4572E),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7F9),
      ),
      home: const SplashScreen(),
    );
  }
}

// --- STAGE 1: SPLASH SCREEN ---
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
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
      backgroundColor: const Color(0xFF0A2342),
      body: Center(
        child: Image.asset(
          'assets/orina_law_logo.png',
          width: 180,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.account_balance, size: 120, color: Colors.white),
        ),
      ),
    );
  }
}

// --- STAGE 2: FIRM PROFILE ---
class FirmProfileScreen extends StatelessWidget {
  const FirmProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/orina_law_logo.png',
                    height: 150,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.account_balance,
                        size: 100,
                        color: Color(0xFF0A2342)),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "ORINA & ORINA ADVOCATES LLP",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0A2342)),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                    child: Text(
                      "Malik Heights, 3rd Floor, Suite 306\nNgong Road, Nairobi, Kenya\ninfo@orinalaw.com",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE4572E),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const MainMenuScreen()),
                    );
                  },
                  child: const Text("ACCESS LEGAL INSTRUMENTS",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- STAGE 3: MAIN MENU (Dashboard) ---
class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            const Header(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    MenuCard(
                      title: 'LEGAL INSTRUMENTS',
                      icon: Icons.gavel_rounded,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const HomeScreen())),
                    ),
                    MenuCard(
                      title: 'RIGHT TO BE FORGOTTEN',
                      icon: Icons.shield_outlined,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const RTBFScreen())),
                    ),
                    MenuCard(
                      title: 'CHILD DIRECTORY',
                      icon: Icons.contact_phone_rounded,
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const DirectoryScreen())),
                    ),
                    MenuCard(
                      title: 'REPORT VIOLATION',
                      icon: Icons.report_problem_outlined,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ReportScreen()),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Footer(),
          ],
        ),
      ),
    );
  }
}

// --- HELPER WIDGETS ---

class Header extends StatelessWidget {
  const Header({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 80, bottom: 40, left: 20, right: 20),
      decoration: const BoxDecoration(color: Color(0xFF0A2342)),
      child: Column(
        children: [
          Image.asset(
            'assets/orina_law_logo.png',
            height: 80,
            errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.account_balance,
                size: 60,
                color: Colors.white),
          ),
          const SizedBox(height: 15),
          const Text(
            'LAWS & RIGHTS LIBRARY',
            style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w400,
                letterSpacing: 3.0),
          ),
        ],
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  void _launch(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Column(
        children: [
          const Text('ORINA LAW | Orina and Orina Advocates LLP',
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0A2342))),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ContactIconButton(
                  icon: Icons.phone,
                  label: 'CALL',
                  onTap: () => _launch('tel:0727661397')),
              _ContactIconButton(
                  icon: Icons.email,
                  label: 'EMAIL',
                  onTap: () => _launch('mailto:info@orinalaw.com')),
              _ContactIconButton(
                  icon: Icons.language,
                  label: 'WEB',
                  onTap: () => _launch('https://orinalaw.com')),
            ],
          ),
        ],
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  const MenuCard(
      {super.key,
      required this.title,
      required this.icon,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(color: Color(0xFFF0F0F0)),
        ),
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: const Color(0xFFE4572E)),
            const SizedBox(height: 12),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0A2342))),
          ],
        ),
      ),
    );
  }
}

class _ContactIconButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ContactIconButton(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton.filledTonal(
            onPressed: onTap,
            icon: Icon(icon),
            style:
                IconButton.styleFrom(foregroundColor: const Color(0xFFE4572E))),
        Text(label,
            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
