import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class FirmProfileScreen extends StatelessWidget {
  const FirmProfileScreen({super.key});

  static const Color primaryBlue = Color(0xFF0A2342);
  static const Color accentOrange = Color(0xFFE4572E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: primaryBlue,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: const Text(
                "ORINA & ORINA ADVOCATES",
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5),
              ),
              background: Container(
                color: primaryBlue,
                child: const Center(
                  child: Opacity(
                    opacity: 0.15,
                    child: Icon(
                      Icons.account_balance,
                      size: 90,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              _buildSectionHeader("OUR MISSION"),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Orina & Orina Advocates LLP is a premier technology-driven law firm. We specialize in navigating the complexities of Data Privacy, Child Protection, and Commercial Law to provide our clients with cutting-edge legal solutions in a digital age.",
                  style: TextStyle(
                      fontSize: 14, height: 1.6, color: Colors.black87),
                ),
              ),
              const SizedBox(height: 10),
              const Divider(indent: 20, endIndent: 20),
              _buildSectionHeader("CONTACT INFORMATION"),
              _buildContactCard(
                emails: ["info@orinalaw.com", "orina.obwochalaw@gmail.com"],
                phones: ["0727661397", "0758490666"],
              ),
              const SizedBox(height: 10),
              const Divider(indent: 20, endIndent: 20),
              _buildSectionHeader("HEADQUARTERS"),
              _buildLocationTile(),
              const SizedBox(height: 100),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 15),
      child: Text(
        title,
        style: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            fontSize: 11,
            color: accentOrange),
      ),
    );
  }

  Widget _buildContactCard(
      {required List<String> emails, required List<String> phones}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            // FIXED: Using .withValues instead of .withOpacity
            side: BorderSide(color: Colors.grey.withValues(alpha: 0.1))),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              ...emails.map((email) => ListTile(
                    visualDensity: VisualDensity.compact,
                    leading: const Icon(Icons.email_outlined,
                        size: 18, color: primaryBlue),
                    title: Text(email, style: const TextStyle(fontSize: 13)),
                    onTap: () => launchUrl(Uri(scheme: 'mailto', path: email)),
                  )),
              ...phones.map((phone) => ListTile(
                    visualDensity: VisualDensity.compact,
                    leading: const Icon(Icons.phone_android,
                        size: 18, color: primaryBlue),
                    title: Text(phone, style: const TextStyle(fontSize: 13)),
                    onTap: () => launchUrl(Uri(scheme: 'tel', path: phone)),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLocationTile() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            // FIXED: Using .withValues instead of .withOpacity
            side: BorderSide(color: Colors.grey.withValues(alpha: 0.1))),
        child: const ListTile(
          contentPadding: EdgeInsets.all(15),
          leading: CircleAvatar(
            backgroundColor: primaryBlue,
            child: Icon(Icons.location_on, color: Colors.white, size: 20),
          ),
          title: Text("Malik Heights, Nairobi",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          subtitle: Text(
            "Ngong Road, 3rd Floor, Suite 306\nOpposite The Greenhouse\nP.O. Box 2012 - 00100",
            style: TextStyle(fontSize: 12, height: 1.4),
          ),
        ),
      ),
    );
  }
}
