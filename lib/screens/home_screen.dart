import 'package:flutter/material.dart';
import 'designer_screen.dart';
import 'detective_screen.dart';

class HomeScreen extends StatelessWidget {
  final bool isBengali;
  final VoidCallback onToggleLanguage;

  const HomeScreen({
    super.key,
    required this.isBengali,
    required this.onToggleLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final subtitle = isBengali
        ? 'একটি অ্যাপ, দুটি শক্তিশালী AI বিভাগ।'
        : 'One app, two focused AI modules.';
    final designerTitle = isBengali ? 'AI Designer' : 'AI Designer';
    final designerDesc = isBengali
        ? 'DJ ব্যানার, থাম্বনেইল, পোস্টার'
        : 'DJ banners, thumbnails, posters';
    final detectiveTitle = isBengali ? 'Video Detective' : 'Video Detective';
    final detectiveDesc = isBengali
        ? 'YouTube লিংক থেকে ভিডিও পাসওয়ার্ড ও লেখা'
        : 'Video passwords & OCR from YouTube links';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'AI MASTER STUDIO',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.6),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: OutlinedButton(
              onPressed: onToggleLanguage,
              child: Text(isBengali ? 'EN' : 'বাংলা'),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _ModuleCard(
                      icon: Icons.palette_outlined,
                      title: designerTitle,
                      description: designerDesc,
                      accent: const Color(0xFFFFD400),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DesignerScreen(isBengali: isBengali),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ModuleCard(
                      icon: Icons.center_focus_weak,
                      title: detectiveTitle,
                      description: detectiveDesc,
                      accent: const Color(0xFF00E5FF),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetectiveScreen(isBengali: isBengali),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF16161A),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white12),
                ),
                child: Text(
                  isBengali
                      ? 'ফ্রি ও ওপেন-সোর্স ধারায় তৈরি • কোনো সাবস্ক্রিপশন নেই'
                      : 'Free & open-source stack • No subscriptions',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color accent;
  final VoidCallback onTap;

  const _ModuleCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Ink(
        height: 190,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF16161A),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 34, color: accent),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(fontSize: 13, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
