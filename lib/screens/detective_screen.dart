import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DetectiveScreen extends StatefulWidget {
  final bool isBengali;
  const DetectiveScreen({super.key, required this.isBengali});

  @override
  State<DetectiveScreen> createState() => _DetectiveScreenState();
}

class _DetectiveScreenState extends State<DetectiveScreen> {
  final TextEditingController _linkController = TextEditingController();
  final TextEditingController _textController = TextEditingController();
  String? _videoId;
  List<String> _findings = [];

  String? _extractVideoId(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;
    final patterns = [
      RegExp(r'youtu\.be/([A-Za-z0-9_-]{11})'),
      RegExp(r'[?&]v=([A-Za-z0-9_-]{11})'),
      RegExp(r'shorts/([A-Za-z0-9_-]{11})'),
      RegExp(r'embed/([A-Za-z0-9_-]{11})'),
    ];
    for (final p in patterns) {
      final m = p.firstMatch(trimmed);
      if (m != null) return m.group(1);
    }
    if (RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(trimmed)) return trimmed;
    return null;
  }

  void _scan() {
    final vid = _extractVideoId(_linkController.text);
    final raw = _textController.text;
    final found = <String>{};

    final keywordMatches = RegExp(
      r'(?:pass(?:word)?|pwd|code|key|pin|zip|rar|unlock|পাসওয়ার্ড|পাসওয়ার্ড|কোড)\s*[:=\-#]?\s*([A-Za-z0-9@._\-!#$%^&*]{3,40})',
      caseSensitive: false,
    ).allMatches(raw);
    for (final m in keywordMatches) {
      found.add(m.group(0)!.trim());
    }

    final tokenMatches = RegExp(
      r'\b(?=[A-Za-z0-9@._-]*\d)(?=[A-Za-z0-9@._-]*[A-Za-z])[A-Za-z0-9@._-]{5,24}\b',
    ).allMatches(raw);
    for (final m in tokenMatches) {
      final t = m.group(0)!;
      if (!t.startsWith('http') && !t.contains('youtu')) {
        found.add(t);
      }
    }

    setState(() {
      _videoId = vid;
      _findings = found.toList();
    });
  }

  @override
  void dispose() {
    _linkController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bn = widget.isBengali;
    return Scaffold(
      appBar: AppBar(title: const Text('Video Detective')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _linkController,
            decoration: InputDecoration(
              labelText: bn ? 'YouTube লিংক বা Video ID' : 'YouTube Link or Video ID',
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _textController,
            maxLines: 5,
            decoration: InputDecoration(
              labelText: bn
                  ? 'ডেসক্রিপশন / কমেন্ট / কপি করা লেখা পেস্ট করুন'
                  : 'Paste description, comments, or copied text',
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _scan,
            icon: const Icon(Icons.search),
            label: Text(bn ? 'কোড ও পাসওয়ার্ড স্ক্যান করুন' : 'Scan Codes & Passwords'),
          ),
          const SizedBox(height: 16),
          if (_videoId != null)
            Card(
              child: ListTile(
                title: Text(bn ? 'Video ID পাওয়া গেছে' : 'Video ID Detected'),
                subtitle: Text(_videoId!),
                trailing: IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: _videoId!));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(bn ? 'কপি হয়েছে' : 'Copied')),
                    );
                  },
                ),
              ),
            ),
          const SizedBox(height: 8),
          if (_findings.isEmpty)
            Text(
              bn
                  ? 'স্ক্যান করলে সম্ভাব্য পাসওয়ার্ড বা কোড এখানে দেখাবে।'
                  : 'Potential passwords or codes will appear here after scan.',
              style: const TextStyle(color: Colors.white70),
            )
          else
            ..._findings.map(
              (item) => Card(
                child: ListTile(
                  title: Text(item),
                  trailing: IconButton(
                    icon: const Icon(Icons.copy),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: item));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(bn ? 'কপি হয়েছে' : 'Copied')),
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
