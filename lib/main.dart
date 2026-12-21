import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const AiMasterStudioApp());
}

class AiMasterStudioApp extends StatefulWidget {
  const AiMasterStudioApp({super.key});

  @override
  State<AiMasterStudioApp> createState() => _AiMasterStudioAppState();
}

class _AiMasterStudioAppState extends State<AiMasterStudioApp> {
  bool isBengali = true;

  void toggleLanguage() {
    setState(() {
      isBengali = !isBengali;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI MASTER STUDIO',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0C),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFFD400),
          secondary: Color(0xFFFF2E4C),
          surface: Color(0xFF16161A),
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(
        isBengali: isBengali,
        onToggleLanguage: toggleLanguage,
      ),
    );
  }
}
