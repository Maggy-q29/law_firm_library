import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

class DirectoryScreen extends StatefulWidget {
  const DirectoryScreen({super.key});

  @override
  State<DirectoryScreen> createState() => _DirectoryScreenState();
}

class _DirectoryScreenState extends State<DirectoryScreen> {
  // CONSOLIDATED DIRECTORY LIST
  final List<Map<String, String>> _allContacts = [
    {
      "name": "Office of the Data Protection Commissioner (ODPC)",
      "group": "National",
      "role": "Privacy Oversight",
      "phone": "0796954269",
      "email": "info@odpc.go.ke",
      "website": "https://www.odpc.go.ke"
    },
    {
      "name": "DCI - Cybercrime Unit",
      "group": "National",
      "role": "Cyber Investigations",
      "phone": "0800722203",
      "email": "cybercrime@dcikenya.go.ke",
      "website": "https://www.dci.go.ke"
    },
    {
      "name": "Childline Kenya",
      "group": "Local/NGO",
      "role": "Emergency Helpline",
      "phone": "116",
      "email": "info@childlinekenya.co.ke",
      "website": "https://childlinekenya.co.ke"
    },
    {
      "name": "UNICEF Kenya",
      "group": "International",
      "role": "Child Rights Advocacy",
      "phone": "0207622000",
      "email": "nairobi@unicef.org",
      "website": "https://www.unicef.org/kenya"
    },
    {
      "name": "Internet Watch Foundation (IWF)",
      "group": "International",
      "role": "Content Safety Reporting",
      "phone": "",
      "email": "report@iwf.org.uk",
      "website": "https://www.iwf.org.uk"
    },
  ];

  List<Map<String, String>> _foundContacts = [];

  @override
  void initState() {
    _foundContacts = _allContacts;
    super.initState();
  }

  void _runFilter(String query) {
    setState(() {
      _foundContacts = _allContacts.where((item) {
        return item["name"]!.toLowerCase().contains(query.toLowerCase()) ||
            item["group"]!.toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) throw 'Could not launch $url';
  }

  // --- FIXED SHARE LOGIC FOR 2026 API ---
  void _shareContact(Map<String, String> contact) {
    final String shareText = "Child Safety Resource:\n"
        "${contact['name']}\n"
        "Contact: ${contact['phone']!.isNotEmpty ? contact['phone'] : contact['email']}\n"
        "Web: ${contact['website']}";

    // Use the modern SharePlus instance and ShareParams
    SharePlus.instance.share(
      ShareParams(
        text: shareText,
        subject: "Shared via Safety Library",
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color legalBlue = Color(0xFF0A2342);
    const Color safetyOrange = Color(0xFFE4572E);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("SAFETY DIRECTORY",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: legalBlue,
        elevation: 0.5,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: _runFilter,
              decoration: InputDecoration(
                hintText: 'Search resources...',
                prefixIcon: const Icon(Icons.search, color: legalBlue),
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _foundContacts.length,
              itemBuilder: (context, index) {
                final item = _foundContacts[index];
                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: ExpansionTile(
                    leading: CircleAvatar(
                      backgroundColor: legalBlue.withValues(alpha: 0.05),
                      child: Icon(
                        item['group'] == "International"
                            ? Icons.public
                            : Icons.gavel,
                        size: 18,
                        color: legalBlue,
                      ),
                    ),
                    title: Text(item['name']!,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: legalBlue)),
                    subtitle: Text(item['group']!,
                        style: const TextStyle(
                            color: safetyOrange,
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['role']!,
                                style: const TextStyle(fontSize: 13)),
                            const Divider(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                if (item['phone']!.isNotEmpty)
                                  IconButton(
                                      icon: const Icon(Icons.phone,
                                          color: Colors.green),
                                      onPressed: () =>
                                          _launchUrl('tel:${item['phone']}')),
                                if (item['email']!.isNotEmpty)
                                  IconButton(
                                      icon: const Icon(Icons.email,
                                          color: safetyOrange),
                                      onPressed: () => _launchUrl(
                                          'mailto:${item['email']}')),
                                if (item['website']!.isNotEmpty)
                                  IconButton(
                                      icon: const Icon(Icons.language,
                                          color: Colors.blue),
                                      onPressed: () =>
                                          _launchUrl(item['website']!)),
                                IconButton(
                                    icon: const Icon(Icons.share,
                                        color: Colors.blueGrey),
                                    onPressed: () => _shareContact(item)),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
