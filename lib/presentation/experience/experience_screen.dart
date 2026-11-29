import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/hover_effects.dart';
import 'package:roman_portfolio/widgets/section_tag_name.dart';

class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double titleSize = ResponsiveLayout.value<double>(
      context,
      mobile: 32,
      tablet: 40,
      desktop: 48,
    );

    return SectionContainer(
      backgroundColor: const Color(0xFF0A111C),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTagName(title: 'EXPERIENCE & EDUCATION'),
          const SizedBox(height: 16),
          Text(
            'Where I have shipped.',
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
            'Production mobile engineering experience across hospitality POS ecosystems, field-force automation, and computer science fundamentals.',
            style: GoogleFonts.poppins(
              color: Colors.grey.shade400,
              fontSize: 15.5,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              final bool twoColumn = constraints.maxWidth >= 900;
              if (!twoColumn) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildFullTimeCard(),
                    const SizedBox(height: 20),
                    _buildInternCard(),
                    const SizedBox(height: 20),
                    _buildEducationCard(),
                  ],
                );
              }
              return Column(
                children: [
                  _buildFullTimeCard(),
                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildInternCard()),
                      const SizedBox(width: 20),
                      Expanded(child: _buildEducationCard()),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFullTimeCard() {
    return _ExperienceCard(
      badge: 'FULL-TIME',
      period: 'Mar 2026 – Present',
      role: 'Software Developer',
      organization: 'Eon Systems',
      accentColor: const Color(0xFF00FFFF),
      highlights: const [
        'Develop and maintain production Flutter apps across restaurant POS (20+ branches) and field-sales (350+ agents) suites inside a 6-member cross-functional team.',
        'Own end-to-end delivery across connected POS, kitchen display (KDS), order tracking, and self-ordering kiosk apps from UI implementation to REST API release.',
        'Integrated bKash MFS and MTB NFC payment workflows alongside JWT-based authentication for secure digital checkouts.',
        'Designed reusable offline-first data synchronization patterns, participated in code reviews, and resolved live production issues.',
      ],
      tags: const [
        'Flutter',
        'BLoC',
        'Offline-First',
        'REST API (Dio)',
        'bKash MFS',
        'MTB NFC',
        'Sunmi POS',
      ],
    );
  }

  Widget _buildInternCard() {
    return _ExperienceCard(
      badge: 'INTERNSHIP',
      period: 'Dec 2025 – Feb 2026',
      role: 'Software Developer Intern',
      organization: 'Eon Systems',
      accentColor: const Color(0xFF00FF88),
      highlights: const [
        'Built modular Flutter UI components and debugged issues across shipped production mobile products.',
        'Promoted to full-time Software Developer ahead of schedule after delivering assigned Flutter modules early.',
      ],
      tags: const ['Flutter', 'Dart', 'Modular UI', 'Production Debugging'],
    );
  }

  Widget _buildEducationCard() {
    return _ExperienceCard(
      badge: 'EDUCATION & CERT',
      period: '2023 – Expected Apr 2027',
      role: 'B.Sc. in Computer Science & Engineering',
      organization: 'Uttara University · Dhaka, Bangladesh',
      accentColor: const Color(0xFFD500F9),
      highlights: const [
        'Certification: App Development with Flutter — Ostad (2025).',
        'Author of two published Dart & Flutter open-source packages on pub.dev (netly & posprint_kit).',
      ],
      tags: const ['CSE', 'Algorithms & DS', 'Ostad Flutter Cert', 'pub.dev'],
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  final String badge;
  final String period;
  final String role;
  final String organization;
  final Color accentColor;
  final List<String> highlights;
  final List<String> tags;

  const _ExperienceCard({
    required this.badge,
    required this.period,
    required this.role,
    required this.organization,
    required this.accentColor,
    required this.highlights,
    required this.tags,
  });

  @override
  Widget build(BuildContext context) {
    return HoverSurfaceCard(
      accentColor: accentColor,
      padding: const EdgeInsets.all(26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 8,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: accentColor.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Text(
                    badge,
                    style: GoogleFonts.poppins(
                      color: accentColor,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                Text(
                  period,
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade400,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            role,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            organization,
            style: GoogleFonts.poppins(
              color: accentColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          ...highlights.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: accentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      point,
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade300,
                        fontSize: 13.5,
                        height: 1.55,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tags
                .map(
                  (tag) => HoverChip(
                    label: tag,
                    accentColor: accentColor,
                    fontSize: 11.5,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
