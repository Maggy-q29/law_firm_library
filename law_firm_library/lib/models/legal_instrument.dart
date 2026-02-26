class Section {
  final String id;
  final String title;
  final String heading;
  final String content;

  Section(
      {required this.id,
      required this.title,
      required this.heading,
      required this.content});

  factory Section.fromJson(Map<String, dynamic> json,
      {String defaultHeading = ''}) {
    return Section(
      // Handles both "id" and "article" keys
      id: (json['id'] ?? json['article'] ?? '').toString(),
      title: json['title'] ?? json['section_title'] ?? '',
      heading: json['heading'] ?? defaultHeading,
      content: json['content'] ?? 'Content available in full act.',
    );
  }
}

class LawPart {
  final String partNumber;
  final String title;
  final List<Section> sections;

  LawPart(
      {required this.partNumber, required this.title, required this.sections});

  factory LawPart.fromJson(Map<String, dynamic> json) {
    String pNum =
        (json['part_number'] ?? json['chapter_number'] ?? '').toString();
    String pTitle = json['title'] ?? '';

    // Look for sections/articles inside the part
    var sList =
        json['sections'] ?? json['relevant_sections'] ?? json['articles'] ?? [];

    return LawPart(
      partNumber: pNum,
      title: pTitle,
      sections: (sList as List)
          .map((s) => Section.fromJson(s, defaultHeading: "$pNum: $pTitle"))
          .toList(),
    );
  }
}

class LegalInstrument {
  final String id;
  final String title;
  final String intro;
  final Map<String, dynamic>? metadata;
  final List<Section> sections;
  final List<LawPart>? parts;

  LegalInstrument(
      {required this.id,
      required this.title,
      required this.intro,
      this.metadata,
      required this.sections,
      this.parts});

  factory LegalInstrument.fromJson(String id, Map<String, dynamic> json) {
    List<Section> flattenedSections = [];
    List<LawPart> parsedParts = [];

    // 1. Try to parse Parts/Chapters
    var groupList = json['parts'] ?? json['chapters'];
    if (groupList != null && groupList is List) {
      for (var groupJson in groupList) {
        final part = LawPart.fromJson(groupJson);
        parsedParts.add(part);
        flattenedSections.addAll(part.sections);
      }
    }

    // 2. Fallback: If no parts, look for a flat list (Cybercrimes/Constitution)
    if (flattenedSections.isEmpty) {
      var flatList = json['sections'] ??
          json['relevant_sections'] ??
          json['relevant_articles'] ??
          [];
      for (var s in flatList) {
        flattenedSections.add(Section.fromJson(s,
            defaultHeading: json['document_title'] ?? 'General'));
      }
    }

    return LegalInstrument(
      id: id,
      title: json['document_title'] ?? json['title'] ?? 'Legal Instrument',
      intro: json['intro'] ?? json['preamble'] ?? '',
      metadata: json['metadata'] as Map<String, dynamic>?,
      sections: flattenedSections,
      parts: parsedParts.isNotEmpty ? parsedParts : null,
    );
  }
}

// --- KEEPING YOUR TOC HELPER UNCHANGED ---
extension LegalInstrumentTOCHelper on LegalInstrument {
  TableOfContents get tableOfContents {
    List<TOCGroup> groups = [];
    if (parts != null) {
      for (var part in parts!) {
        List<TOCItem> sectionItems = part.sections.map((s) {
          return TOCItem(id: s.id, label: "Section ${s.id}", title: s.title);
        }).toList();
        groups.add(TOCGroup(
          groupTitle: "${part.partNumber}: ${part.title}".toUpperCase(),
          items: sectionItems,
        ));
      }
    }
    return TableOfContents(instrumentTitle: title, groups: groups);
  }
}

class TOCItem {
  final String id;
  final String label;
  final String title;
  TOCItem({required this.id, required this.label, required this.title});
}

class TOCGroup {
  final String groupTitle;
  final List<TOCItem> items;
  TOCGroup({required this.groupTitle, required this.items});
}

class TableOfContents {
  final String instrumentTitle;
  final List<TOCGroup> groups;
  TableOfContents({required this.instrumentTitle, required this.groups});
}
