import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:file_picker/file_picker.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final _formKey = GlobalKey<FormState>();

  // Form Data
  bool _isAnonymous = true;
  String _urgency = 'No';
  String? _fileName;
  final List<String> _selectedIssues = [];
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _platformController = TextEditingController();

  final List<String> _issueOptions = [
    "Unauthorized photo/video",
    "Personal info shared",
    "Cyberbullying",
    "Sexual content",
    "Fake account",
    "School data misuse"
  ];

  // Logic to pick a file/screenshot
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'pdf'],
    );

    if (result != null) {
      setState(() {
        _fileName = result.files.single.name;
      });
    }
  }

  void _submitReport() async {
    if (_formKey.currentState!.validate()) {
      final String body = Uri.encodeComponent("CHILD PRIVACY REPORT\n"
          "--------------------\n"
          "Anonymous: ${_isAnonymous ? 'Yes' : 'No'}\n"
          "Immediate Danger: $_urgency\n"
          "Platform: ${_platformController.text}\n"
          "Issues: ${_selectedIssues.join(', ')}\n"
          "Evidence: ${_fileName ?? 'No file attached'}\n"
          "Description: ${_descController.text}\n");

      final Uri emailUri = Uri.parse(
          "mailto:info@orinalaw.com?subject=Privacy Violation Report&body=$body");

      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color legalBlue = Color(0xFF0A2342);

    return Scaffold(
      appBar: AppBar(
        title: const Text("REPORT VIOLATION",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: legalBlue,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text("1. Reporting Anonymously?",
                style: TextStyle(fontWeight: FontWeight.bold)),
            SwitchListTile(
              title: Text(_isAnonymous
                  ? "Yes - Keep me anonymous"
                  : "No - I will provide details"),
              value: _isAnonymous,
              onChanged: (val) => setState(() => _isAnonymous = val),
            ),

            const SizedBox(height: 20),
            const Text("2. Immediate Danger?",
                style: TextStyle(fontWeight: FontWeight.bold)),

            // FIXED: Using 'groupValue' instead of 'value' to resolve compiler error
            RadioGroup<String>(
              groupValue: _urgency,
              onChanged: (val) => setState(() => _urgency = val!),
              child: Row(
                children: ["Yes", "No", "Not sure"]
                    .map((option) => Expanded(
                          child: RadioListTile<String>(
                            title: Text(option,
                                style: const TextStyle(fontSize: 12)),
                            value: option,
                          ),
                        ))
                    .toList(),
              ),
            ),

            const SizedBox(height: 20),
            const Text("3. Evidence (Optional)",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _pickFile,
              icon: const Icon(Icons.attach_file),
              label: Text(_fileName ?? "Upload Screenshot"),
              style: OutlinedButton.styleFrom(foregroundColor: legalBlue),
            ),

            const SizedBox(height: 20),
            const Text("4. What Happened?",
                style: TextStyle(fontWeight: FontWeight.bold)),
            TextFormField(
              controller: _platformController,
              decoration: const InputDecoration(
                  labelText: "Platform (e.g., TikTok, Facebook)"),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text("Select Issues:",
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ),
            ..._issueOptions.map((issue) => CheckboxListTile(
                  title: Text(issue, style: const TextStyle(fontSize: 13)),
                  value: _selectedIssues.contains(issue),
                  onChanged: (bool? val) {
                    setState(() {
                      val!
                          ? _selectedIssues.add(issue)
                          : _selectedIssues.remove(issue);
                    });
                  },
                )),

            const SizedBox(height: 20),
            TextFormField(
              controller: _descController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE4572E),
                padding: const EdgeInsets.symmetric(vertical: 18),
              ),
              onPressed: _submitReport,
              child: const Text("SUBMIT TO ADVOCATE",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
