import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/legal_instrument.dart';
import 'package:flutter/foundation.dart';

class LegalLoader {
  static Future<List<LegalInstrument>> loadAllInstruments() async {
    List<LegalInstrument> instruments = [];

    try {
      final indexContent =
          await rootBundle.loadString('assets/laws/index.json');
      final Map<String, dynamic> decoded = json.decode(indexContent);
      final List<dynamic> indexData = decoded['legal_library_index'] ?? [];

      for (var entry in indexData) {
        String id = entry['id']?.toString() ?? '';
        if (id.isEmpty) continue;

        // 1. Check if content is already in index.json
        // Added 'relevant_sections' to your check list
        bool hasInlineContent = entry.containsKey('parts') ||
            entry.containsKey('sections') ||
            entry.containsKey('relevant_sections') ||
            entry.containsKey('relevant_articles');

        if (hasInlineContent) {
          instruments.add(LegalInstrument.fromJson(id, entry));
        } else {
          // 2. Load from external file
          // FIX: Check if ID already contains '.json' to avoid double extensions
          String fileName = id.endsWith('.json') ? id : '$id.json';
          String path = 'assets/laws/$fileName';

          try {
            final content = await rootBundle.loadString(path);
            final Map<String, dynamic> jsonData = json.decode(content);
            instruments.add(LegalInstrument.fromJson(id, jsonData));
          } catch (e) {
            debugPrint('⚠️ Asset Missing: $path');
          }
        }
      }
    } catch (e) {
      debugPrint('❌ Critical Loader Error: $e');
    }

    // Sort alphabetically by title
    instruments.sort((a, b) => a.title.compareTo(b.title));
    return instruments;
  }
}
