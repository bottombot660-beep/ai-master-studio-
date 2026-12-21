import 'package:flutter/material.dart';

class DesignerScreen extends StatelessWidget {
  final bool isBengali;
  const DesignerScreen({super.key, required this.isBengali});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Designer')),
      body: Center(
        child: Text(
          isBengali
              ? 'ধাপ ২-এ এখানে DJ থাম্বনেইল ক্যানভাস ও লেয়ার এডিটর আসবে।'
              : 'DJ thumbnail canvas & layer editor arrives in Step 2.',
        ),
      ),
    );
  }
}
