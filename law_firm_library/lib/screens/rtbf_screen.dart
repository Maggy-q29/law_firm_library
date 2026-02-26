import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class RTBFScreen extends StatelessWidget {
  const RTBFScreen({super.key});

  static const Color primaryBlue = Color(0xFF0A2342);
  static const Color secondaryGold = Color(0xFFC5A059);
  static const Color accentOrange = Color(0xFFE4572E);

  final String _odpcLink =
      "https://www.odpc.go.ke/wp-content/uploads/2024/03/THE-DATA-PROTECTION-GENERAL-REGULATIONS-2021-1.pdf";

  Future<void> _launchURL() async {
    final Uri url = Uri.parse(_odpcLink);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint("Could not launch legal document link.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        title: const Text(
          'RIGHT TO ERASURE',
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 2.0),
        ),
        backgroundColor: primaryBlue,
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf_rounded),
            onPressed: _launchURL,
            tooltip: "Open Regulations PDF",
          )
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _launchEmailDraft(),
        backgroundColor: accentOrange,
        elevation: 4,
        icon: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
        label: const Text(
          "START LEGAL PROCESS",
          style: TextStyle(
              color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildHeader("STATUTORY COMPLIANCE", "Laws of Kenya", primaryBlue),
          const SizedBox(height: 8),
          _buildHeader("REGULATION 12", "Erasure Procedure", secondaryGold),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(height: 1, thickness: 1, color: Color(0xFFE0E0E0)),
          ),
          const Text(
            'The Right to be Forgotten',
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w900, color: primaryBlue),
          ),
          const SizedBox(height: 12),
          const Text(
            'Under Section 40 of the Data Protection Act, you have the statutory right to demand that a data controller deletes your personal records.',
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                height: 1.5,
                color: Colors.black87),
          ),
          const SizedBox(height: 24),
          _buildLegalSection("Section 40(1)", "The Mandate for Erasure",
              "A data subject may request a data controller or processor to erase, without undue delay, personal data that is no longer authorised to retain, is irrelevant, excessive or has been obtained unlawfully."),
          const SizedBox(height: 16),
          _buildLegalSection(
              "Regulation 12 & Form DPG 5",
              "Timeline for Compliance",
              "Requests are made via Form DPG 5. The processor must, within fourteen (14) days, erase the data if the grounds are met and notify any third parties who received that data."),
          const SizedBox(height: 30),
          Text(
            "LEGAL GROUNDS FOR APPLICATION",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 10,
                color: Colors.grey[600],
                letterSpacing: 1.5),
          ),
          const SizedBox(height: 16),
          _bulletItem(
              "1", "Data is no longer necessary for its original purpose."),
          _bulletItem("2", "Consent has been withdrawn by the data subject."),
          _bulletItem("3", "Data was processed through unlawful means."),
          _bulletItem("4", "Retention is no longer authorized by law."),
          const SizedBox(height: 120),
        ],
      ),
    );
  }

  Widget _buildLegalSection(String title, String subtitle, String content) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: const Border(left: BorderSide(color: primaryBlue, width: 4)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                  color: secondaryGold,
                  letterSpacing: 0.5)),
          const SizedBox(height: 2),
          Text(subtitle,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: primaryBlue)),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(
                fontSize: 13,
                height: 1.5,
                color: Colors.black87), // FIXED: Corrected color getter
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(String label, String title, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 10,
                letterSpacing: 1.5)),
        Text(title.toUpperCase(),
            style: TextStyle(
                color: color, fontWeight: FontWeight.w900, fontSize: 18)),
      ],
    );
  }

  Widget _bulletItem(String number, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 20,
            width: 20,
            decoration: BoxDecoration(
              color: accentOrange.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(number,
                  style: const TextStyle(
                      color: accentOrange,
                      fontSize: 10,
                      fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text,
                style: const TextStyle(
                    fontSize: 13, color: Colors.black87, height: 1.4)),
          ),
        ],
      ),
    );
  }

  void _launchEmailDraft() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'info@orinalaw.com',
      query:
          'subject=Formal Request for Erasure (Section 40 DPA)&body=To the Data Protection Officer,%0D%0A%0D%0AI hereby formally request the erasure of my personal data pursuant to Section 40 of the Data Protection Act and Regulation 12 (Form DPG 5).%0D%0A%0D%0AReason for request: ',
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }
}
