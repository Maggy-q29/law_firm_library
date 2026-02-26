import 'package:flutter/material.dart';
import 'home_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const Color primaryBlue = Color(0xFF0A2342);
  static const Color accentOrange = Color(0xFFE4572E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/orina_law_logo.png'),
        ),
        title: const Text("LIBRARY MENU",
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: primaryBlue)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: primaryBlue),
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _buildMenuCard(context, "LEGAL\nINSTRUMENTS", Icons.menu_book_rounded,
              const HomeScreen()),
          _buildMenuCard(context, "RIGHT TO BE\nFORGOTTEN",
              Icons.phonelink_erase_rounded, null),
          _buildMenuCard(context, "REPORT\nVIOLATION",
              Icons.report_gmailerrorred_rounded, null),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
      BuildContext context, String title, IconData icon, Widget? target) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (target != null) {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => target));
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Module under development")));
          }
        },
        borderRadius: BorderRadius.circular(15),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4))
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 40,
                  color: accentOrange), // Reduced size slightly for better fit
              const SizedBox(height: 12),
              Text(title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: primaryBlue)),
            ],
          ),
        ),
      ),
    );
  }
}
