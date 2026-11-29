import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/blinking_dot.dart';
import 'package:roman_portfolio/widgets/hover_effects.dart';
import 'package:roman_portfolio/widgets/section_tag_name.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  static const List<({String category, List<String> skills, Color color})>
  _skillGroups = [
    (
      category: 'LANGUAGES & FRAMEWORKS',
      skills: [
        'Dart',
        'Flutter',
        'Mobile App Dev',
        'Responsive Web UI',
        'Custom Paint',
        'Animations',
      ],
      color: Color(0xFF00FFFF),
    ),
    (
      category: 'STATE & ARCHITECTURE',
      skills: [
        'BLoC',
        'Provider',
        'Clean Architecture',
        'Offline-First Architecture',
        'Repository Pattern',
      ],
      color: Color(0xFFD500F9),
    ),
    (
      category: 'BACKEND, APIS & STORAGE',
      skills: [
        'REST APIs',
        'Dio',
        'Firebase (Auth / Sync / FCM)',
        'Supabase',
        'JWT Auth',
        'SQLite',
        'Hive',
      ],
      color: Color(0xFFFF9100),
    ),
    (
      category: 'MAPS, HARDWARE & PAYMENTS',
      skills: [
        'Google Maps API',
        'OpenStreetMap',
        'Background Location',
        'Wi-Fi / BT / USB Printing',
        'Sunmi POS',
        'bKash MFS',
        'MTB NFC',
      ],
      color: Color(0xFF00FF88),
    ),
    (
      category: 'TOOLS & WORKFLOW',
      skills: [
        'Git',
        'GitHub',
        'pub.dev Publishing',
        'Code Reviews',
        'Agile Collaboration',
      ],
      color: Color(0xFF76FF03),
    ),
    (
      category: 'CORE CS & QUALITY',
      skills: [
        'Data Structures',
        'Algorithms',
        'OOP',
        'SQL',
        'Automated Testing',
      ],
      color: Color(0xFFB0BEC5),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double titleSize = ResponsiveLayout.value<double>(
      context,
      mobile: 32,
      tablet: 40,
      desktop: 48,
    );

    return SectionContainer(
      backgroundColor: const Color(0xFF050B14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTagName(title: 'FLUTTER TOOLBOX'),
          const SizedBox(height: 16),
          Text(
            'Technologies I work with.',
            style: GoogleFonts.poppins(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -1,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Production-tested stack across mobile architecture, real-time backends, hardware POS peripherals, and digital payments.',
            style: GoogleFonts.poppins(
              color: Colors.grey.shade400,
              fontSize: 15.5,
              fontWeight: FontWeight.w400,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 44),
          LayoutBuilder(
            builder: (context, constraints) {
              final double width = constraints.maxWidth;
              final int columns = width < 640 ? 1 : (width < 1000 ? 2 : 3);
              const double spacing = 20;
              final double cardWidth =
                  (width - spacing * (columns - 1)) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: _skillGroups.map((group) {
                  return SizedBox(
                    width: cardWidth,
                    child: _SkillCard(
                      category: group.category,
                      skills: group.skills,
                      themeColor: group.color,
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillCard extends StatelessWidget {
  final String category;
  final List<String> skills;
  final Color themeColor;

  const _SkillCard({
    required this.category,
    required this.skills,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return HoverSurfaceCard(
      accentColor: themeColor,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              BlinkingDot(color: themeColor),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  category,
                  style: GoogleFonts.poppins(
                    color: themeColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: skills
                .map(
                  (skill) => HoverChip(
                    label: skill,
                    accentColor: themeColor,
                    fontSize: 12.5,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
