import 'package:flutter/material.dart';

class LegalDetailScreen extends StatelessWidget {
  final Map<String, dynamic> instrument;

  const LegalDetailScreen({super.key, required this.instrument});

  @override
  Widget build(BuildContext context) {
    // Brand Colors
    const Color primaryBlue = Color(0xFF0A2342);
    const Color secondaryGold = Color(0xFFC5A059);

    // 1. DYNAMIC DATA LOADING
    // This finds the main content list regardless of whether it's named
    // 'parts' (Children Act), 'chapters' (Constitution), or 'sections'.
    final List<dynamic> mainList = instrument['parts'] ??
        instrument['chapters'] ??
        instrument['sections'] ??
        [];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          (instrument['document_title'] ?? "Legal Document").toUpperCase(),
          style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: primaryBlue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: mainList.length,
        itemBuilder: (context, index) {
          final item = mainList[index];

          // 2. NESTED CONTENT LOGIC
          // This handles sub-items (like Articles inside Chapters or Sections inside Parts).
          // If there are no sub-items, it treats the main item as the content itself.
          final List<dynamic> subContent =
              item['sections'] ?? item['articles'] ?? [item];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Display the "Heading" (e.g., PART II or CHAPTER ONE)
              if (item['title'] != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    item['title'].toString().toUpperCase(),
                    style: const TextStyle(
                      color: secondaryGold,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),

              // 3. THE SPREAD OPERATOR (FIXED)
              // We removed .toList() here to fix your Android Studio warning.
              ...subContent.map((section) => Padding(
                    padding: const EdgeInsets.only(bottom: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section/Article ID and Title
                        Text(
                          "${section['id'] != null ? 'Section ${section['id']}: ' : ''}${section['title'] ?? ''}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: primaryBlue,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // The actual law text
                        Text(
                          section['content'] ?? "Content coming soon...",
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.6,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  )),

              const Divider(height: 40, thickness: 1),
            ],
          );
        },
      ),
    );
  }
}
