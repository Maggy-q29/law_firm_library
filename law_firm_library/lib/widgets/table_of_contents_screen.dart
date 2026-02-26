import 'package:flutter/material.dart';
import '../models/legal_instrument.dart';

class TableOfContentsWidget extends StatelessWidget {
  final LegalInstrument instrument;
  final Function(String sectionId) onSectionTap;

  const TableOfContentsWidget({
    super.key,
    required this.instrument,
    required this.onSectionTap,
  });

  @override
  Widget build(BuildContext context) {
    final toc = instrument.tableOfContents;

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 60, 16, 20),
          color: Colors.indigo[900],
          child: Text(
            toc.instrumentTitle,
            style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: toc.groups.length,
            itemBuilder: (context, index) {
              final group = toc.groups[index];
              return ExpansionTile(
                title: Text(group.groupTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                children: group.items.map((item) {
                  return ListTile(
                    dense: true,
                    title: Text("${item.label}: ${item.title}"),
                    onTap: () => onSectionTap(item.id),
                  );
                }).toList(),
              );
            },
          ),
        ),
      ],
    );
  }
}