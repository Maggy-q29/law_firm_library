import 'package:flutter/material.dart';

class ReaderScreen extends StatefulWidget {
  final Map<String, dynamic> instrument;

  const ReaderScreen({super.key, required this.instrument});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  final ScrollController _scrollController = ScrollController();
  final Map<String, GlobalKey> _sectionKeys = {};

  static const Color primaryBlue = Color(0xFF0A2342);
  static const Color accentOrange = Color(0xFFE4572E);

  // Logic to determine the primary list of items (Parts, Chapters, or Sections)
  List<dynamic> get _mainList =>
      widget.instrument['parts'] ??
      widget.instrument['chapters'] ??
      widget.instrument['sections'] ??
      [];

  @override
  void initState() {
    super.initState();
    _initializeKeys();
  }

  void _initializeKeys() {
    for (var item in _mainList) {
      // Look for nested sections/articles within parts/chapters
      final List<dynamic> subItems =
          item['sections'] ?? item['articles'] ?? [item];

      for (var sub in subItems) {
        if (sub['id'] != null) {
          _sectionKeys[sub['id'].toString()] = GlobalKey();
        }
      }
    }
  }

  void _scrollToSection(String id) {
    final key = _sectionKeys[id];
    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.fastOutSlowIn,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final String title =
        (widget.instrument['document_title'] ?? "Legal Reader").toUpperCase();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          title,
          style: const TextStyle(
              fontSize: 12,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0),
        ),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.toc_rounded),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
              tooltip: "Table of Contents",
            ),
          )
        ],
      ),
      // TABLE OF CONTENTS DRAWER
      endDrawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                color: primaryBlue,
                width: double.infinity,
                child: const Text("TABLE OF CONTENTS",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 14)),
              ),
              Expanded(
                child: ListView(
                  children: _sectionKeys.keys.map((id) {
                    return ListTile(
                      leading: Text(id,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: accentOrange)),
                      title: Text("Chapter $id",
                          style: const TextStyle(fontSize: 14)),
                      onTap: () {
                        Navigator.pop(context); // Close drawer
                        _scrollToSection(id);
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: _mainList.length,
        itemBuilder: (context, index) {
          final item = _mainList[index];
          // Handle both top-level sections and nested sections within parts
          final List<dynamic> subContent =
              item['sections'] ?? item['articles'] ?? [item];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header for Part / Chapter
              if (item['title'] != null &&
                  (widget.instrument['parts'] != null ||
                      widget.instrument['chapters'] != null))
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 30, 20, 10),
                  color: primaryBlue.withValues(alpha: 0.03),
                  child: Text(
                    "${item['part_number'] != null ? 'PART ${item['part_number']}: ' : ''}${item['title']}"
                        .toUpperCase(),
                    style: const TextStyle(
                        color: accentOrange,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2),
                  ),
                ),

              // Render individual Sections / Articles
              ...subContent.map((section) {
                final sectionId = section['id']?.toString();
                return Padding(
                  key: sectionId != null ? _sectionKeys[sectionId] : null,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${section['id'] ?? ''}. ${section['title'] ?? ''}",
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: primaryBlue,
                            height: 1.3),
                      ),
                      const SizedBox(height: 10),
                      const Divider(thickness: 1),
                      const SizedBox(height: 10),
                      Text(
                        section['content'] ?? "",
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.7,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
