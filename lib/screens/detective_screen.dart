import 'package:flutter/material.dart';

class DetectiveScreen extends StatelessWidget {
  final bool isBengali;
  const DetectiveScreen({super.key, required this.isBengali});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Video Detective')),
      body: Center(
        child: Text(
          isBengali
              ? 'ধাপ ৩-এ এখানে YouTube লিংক ইনপুট ও পাসওয়ার্ড স্ক্যানার আসবে।'
              : 'YouTube link input & password scanner arrives in Step 3.',
        ),
      ),
    );
  }
}
