import 'package:flutter/material.dart';

class DesignerScreen extends StatefulWidget {
  final bool isBengali;
  const DesignerScreen({super.key, required this.isBengali});

  @override
  State<DesignerScreen> createState() => _DesignerScreenState();
}

class _DesignerScreenState extends State<DesignerScreen> {
  final TextEditingController _headlineController =
      TextEditingController(text: 'DJ NIGHT LIVE');
  final TextEditingController _subtextController =
      TextEditingController(text: 'BASS BOOSTED • 4K MIX');

  int _themeIndex = 0;
  double _fontSize = 30;
  Alignment _textAlign = Alignment.center;

  final List<_BannerTheme> _themes = const [
    _BannerTheme(
      nameBn: 'নিয়ন গোল্ড',
      nameEn: 'Neon Gold',
      colors: [Color(0xFF1A0B2E), Color(0xFFFF2E4C), Color(0xFFFFD400)],
      accent: Color(0xFFFFD400),
    ),
    _BannerTheme(
      nameBn: 'সাইবার ব্লু',
      nameEn: 'Cyber Blue',
      colors: [Color(0xFF061326), Color(0xFF005BB5), Color(0xFF00E5FF)],
      accent: Color(0xFF00E5FF),
    ),
    _BannerTheme(
      nameBn: 'ফায়ার রেড',
      nameEn: 'Fire Red',
      colors: [Color(0xFF140507), Color(0xFF8E0E00), Color(0xFFFF512F)],
      accent: Color(0xFFFFD400),
    ),
  ];

  @override
  void dispose() {
    _headlineController.dispose();
    _subtextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bn = widget.isBengali;
    final theme = _themes[_themeIndex];
    final headline = _headlineController.text.trim().isEmpty
        ? (bn ? 'আপনার শিরোনাম' : 'YOUR HEADLINE')
        : _headlineController.text.trim();
    final subtext = _subtextController.text.trim();

    return Scaffold(
      appBar: AppBar(title: const Text('AI Designer')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: theme.colors,
                ),
                border: Border.all(color: Colors.white24),
              ),
              child: Align(
                alignment: _textAlign,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      headline,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: _fontSize,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: theme.accent.withValues(alpha: 0.9),
                            blurRadius: 16,
                          ),
                        ],
                      ),
                    ),
                    if (subtext.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          subtext,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: theme.accent,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            bn ? 'কালার থিম বেছে নিন' : 'Choose Color Theme',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: List.generate(_themes.length, (i) {
              final t = _themes[i];
              return ChoiceChip(
                label: Text(bn ? t.nameBn : t.nameEn),
                selected: _themeIndex == i,
                onSelected: (_) => setState(() => _themeIndex = i),
              );
            }),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _headlineController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: bn ? 'ব্যানারের বড় লেখা' : 'Banner Headline',
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _subtextController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: bn ? 'সাব-টেক্সট / DJ নাম' : 'Subtext / DJ Tag',
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            bn
                ? 'লেখার সাইজ: ${_fontSize.round()}'
                : 'Font Size: ${_fontSize.round()}',
          ),
          Slider(
            min: 18,
            max: 44,
            value: _fontSize,
            onChanged: (v) => setState(() => _fontSize = v),
          ),
          const SizedBox(height: 6),
          SegmentedButton<Alignment>(
            segments: [
              ButtonSegment(
                value: Alignment.topCenter,
                label: Text(bn ? 'উপরে' : 'Top'),
              ),
              ButtonSegment(
                value: Alignment.center,
                label: Text(bn ? 'মাঝে' : 'Center'),
              ),
              ButtonSegment(
                value: Alignment.bottomCenter,
                label: Text(bn ? 'নিচে' : 'Bottom'),
              ),
            ],
            selected: {_textAlign},
            onSelectionChanged: (s) => setState(() => _textAlign = s.first),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    bn
                        ? 'ব্যানার প্রিভিউ রেডি! (পরের ধাপে PNG সেভ যুক্ত করবো)'
                        : 'Banner preview ready! (PNG export next)',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.check_circle_outline),
            label: Text(bn ? 'ডিজাইন লক / প্রিভিউ' : 'Lock / Preview Design'),
          ),
        ],
      ),
    );
  }
}

class _BannerTheme {
  final String nameBn;
  final String nameEn;
  final List<Color> colors;
  final Color accent;

  const _BannerTheme({
    required this.nameBn,
    required this.nameEn,
    required this.colors,
    required this.accent,
  });
}
