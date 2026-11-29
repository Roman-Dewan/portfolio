import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/hover_effects.dart';
import 'package:roman_portfolio/widgets/section_tag_name.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const List<String> _explorationTopics = [
    'Offline-First Sync Patterns',
    'Sunmi POS & Thermal Printing',
    'bKash MFS & MTB NFC Payments',
    'Open-Source Packages (pub.dev)',
  ];

  @override
  Widget build(BuildContext context) {
    final double titleSize = ResponsiveLayout.value<double>(
      context,
      mobile: 32,
      tablet: 40,
      desktop: 48,
    );
    final double bodySize = ResponsiveLayout.value<double>(
      context,
      mobile: 14.5,
      tablet: 15.5,
      desktop: 16,
    );

    final leftHeading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'More than just',
          style: GoogleFonts.poppins(
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            height: 1.12,
            letterSpacing: -1,
            color: Colors.white,
          ),
        ),
        Text(
          'writing code.',
          style: GoogleFonts.poppins(
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            height: 1.12,
            letterSpacing: -1,
            color: const Color(0xFF00FFFF),
          ),
        ),
      ],
    );

    final rightBody = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'I am a Flutter Developer with full-time production experience at Eon Systems while pursuing my B.Sc. in Computer Science & Engineering at Uttara University. I specialize in shipping reliable, scalable mobile products with Dart, Flutter, and BLoC state management.',
          style: GoogleFonts.poppins(
            color: Colors.grey.shade400,
            fontSize: bodySize,
            fontWeight: FontWeight.w400,
            height: 1.75,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'From multi-branch restaurant POS, kitchen display (KDS), and self-ordering kiosks to field-force automation, NFC/MFS payments, background location tracking, and published pub.dev packages (netly & posprint_kit), I build end-to-end mobile experiences built to perform under real-world constraints.',
          style: GoogleFonts.poppins(
            color: Colors.grey.shade400,
            fontSize: bodySize,
            fontWeight: FontWeight.w400,
            height: 1.75,
          ),
        ),
        const SizedBox(height: 28),
        Text(
          'CURRENT FOCUS AREAS',
          style: GoogleFonts.poppins(
            color: Colors.grey.shade500,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.8,
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _explorationTopics
              .map(
                (topic) => HoverChip(
                  label: topic,
                  accentColor: const Color(0xFF00FFFF),
                  fontSize: 12.5,
                  borderRadius: 20,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );

    return SectionContainer(
      backgroundColor: const Color(0xFF050B14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTagName(title: 'ABOUT ME'),
          const SizedBox(height: 16),
          ResponsiveLayout(
            mobile: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                leftHeading,
                const SizedBox(height: 24),
                rightBody,
              ],
            ),
            tablet: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 4, child: leftHeading),
                const SizedBox(width: 32),
                Expanded(flex: 6, child: rightBody),
              ],
            ),
            desktop: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: leftHeading),
                const SizedBox(width: 48),
                Expanded(flex: 6, child: rightBody),
              ],
            ),
          ),
          const SizedBox(height: 52),
          const _StatsGrid(),
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid();

  static const List<({String value, String label, Color color})> _stats = [
    (
      value: '20+',
      label: 'Restaurant POS Branches',
      color: Color(0xFF00FFFF),
    ),
    (
      value: '350+',
      label: 'Field-Sales Agents',
      color: Color(0xFF00FF88),
    ),
    (
      value: '5+',
      label: 'Production Flutter Apps',
      color: Color(0xFFD500F9),
    ),
    (
      value: '2',
      label: 'Published pub.dev Packages',
      color: Color(0xFFFF9100),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final int columns = width < 560 ? 1 : (width < 920 ? 2 : 4);
        const double spacing = 16;
        final double cardWidth =
            (width - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: _stats.map((stat) {
            return SizedBox(
              width: cardWidth,
              child: HoverSurfaceCard(
                accentColor: stat.color,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stat.value,
                      style: GoogleFonts.poppins(
                        color: stat.color,
                        fontSize: 38,
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      stat.label,
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade300,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
