import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'reader_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color primaryBlue = Color(0xFF0A2342);
  static const Color accentOrange = Color(0xFFE4572E);

  Future<List<Map<String, dynamic>>> _loadAllLaws() async {
    final List<String> lawPaths = [
      'assets/laws/constitution_kenya.json',
      'assets/laws/basic_education_act.json',
      'assets/laws/dpa_2019.json',
      'assets/laws/dpa_general.json',
      'assets/laws/dpa_complaints.json',
      'assets/laws/children_act.json',
      'assets/laws/cybercrimes_act.json',
      'assets/laws/eu_gdpr.json', // Added EU GDPR
      'assets/laws/us_coppa.json', // Added US COPPA
    ];

    List<Map<String, dynamic>> laws = [];

    for (String path in lawPaths) {
      try {
        final String response = await rootBundle.loadString(path);
        final Map<String, dynamic> data = json.decode(response);
        _injectMetadata(data, path);
        laws.add(data);
      } catch (e) {
        debugPrint("Error loading $path: $e");
      }
    }
    return laws;
  }

  void _injectMetadata(Map<String, dynamic> data, String path) {
    if (data['metadata'] == null) {
      data['metadata'] = {};
    }

    if (path.contains('constitution')) {
      data['metadata']['cap_number'] = "The Supreme Law";
    } else if (path.contains('dpa_2019')) {
      data['metadata']['cap_number'] = "Act No. 24 of 2019";
    } else if (path.contains('dpa_general')) {
      data['metadata']['legal_notice_number'] = "L.N. No. 263 of 2021";
    } else if (path.contains('dpa_complaints')) {
      data['metadata']['legal_notice_number'] = "L.N. No. 264 of 2021";
    } else if (path.contains('children_act')) {
      data['metadata']['cap_number'] = "Act No. 29 of 2022";
    } else if (path.contains('cybercrimes')) {
      data['metadata']['cap_number'] = "Cap. 79C (No. 5 of 2018)";
    } else if (path.contains('basic_education')) {
      data['metadata']['cap_number'] = "Act No. 14 of 2013";
    } else if (path.contains('eu_gdpr')) {
      data['metadata']['cap_number'] = "Regulation (EU) 2016/679";
    } else if (path.contains('us_coppa')) {
      data['metadata']['cap_number'] = "15 U.S.C. §§ 6501–6506";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'LEGAL INSTRUMENTS',
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2),
        ),
        backgroundColor: primaryBlue,
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _loadAllLaws(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: accentOrange));
          }

          if (snapshot.hasError ||
              !snapshot.hasData ||
              snapshot.data!.isEmpty) {
            return _buildEmptyState();
          }

          final laws = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 16),
            itemCount: laws.length,
            itemBuilder: (context, index) =>
                _buildLawCard(context, laws[index]),
          );
        },
      ),
    );
  }

  Widget _buildLawCard(BuildContext context, Map<String, dynamic> law) {
    final String title = law['document_title'] ?? "Unknown Law";
    final bool isRegulation = title.toLowerCase().contains('regulation');
    final Color themeColor = isRegulation ? accentOrange : primaryBlue;

    // FIXED: Updated preview logic to dig into 'parts' for nested 'sections'
    List<dynamic> previewItems = [];
    if (law['parts'] != null &&
        law['parts'] is List &&
        law['parts'].isNotEmpty) {
      // If the law uses the 'parts' structure, pull sections from the first part
      previewItems = law['parts'][0]['sections'] ?? [];
    } else {
      previewItems = law['chapters'] ?? law['sections'] ?? [];
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: ExpansionTile(
          backgroundColor: Colors.white,
          collapsedBackgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(side: BorderSide.none),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: themeColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
                isRegulation ? Icons.gavel_rounded : Icons.menu_book_rounded,
                color: themeColor,
                size: 20),
          ),
          title: Text(
            title.toUpperCase(),
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: primaryBlue,
                height: 1.3),
          ),
          subtitle: Text(
            law['metadata']?['cap_number'] ??
                law['metadata']?['legal_notice_number'] ??
                "INTERNATIONAL STATUTE",
            style: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5),
          ),
          children: [
            const Divider(height: 1),
            Container(
              padding: const EdgeInsets.all(16),
              color: const Color(0xFFFBFBFB),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("QUICK PREVIEW",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                          color: Colors.grey)),
                  const SizedBox(height: 8),
                  ...previewItems.take(2).map((item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.circle,
                                size: 6, color: accentOrange),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(item['title'] ?? "Section Preview",
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.black87)),
                            ),
                          ],
                        ),
                      )),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: themeColor,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8))),
                      onPressed: () => _openInstrument(context, law),
                      child: const Text("ACCESS DOCUMENT",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12)),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_open, size: 60, color: Color(0xFFE0E0E0)),
          SizedBox(height: 16),
          Text(
            "Library Empty\nEnsure JSON files are in assets/laws",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ],
      ),
    );
  }

  void _openInstrument(BuildContext context, Map<String, dynamic> instrument) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ReaderScreen(instrument: instrument)),
    );
  }
}
