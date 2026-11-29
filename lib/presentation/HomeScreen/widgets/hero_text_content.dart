import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/core/utils/link_launcher.dart';
import 'package:roman_portfolio/widgets/blinking_dot.dart';
import 'package:roman_portfolio/widgets/contact_modal.dart';
import 'package:roman_portfolio/widgets/hover_effects.dart';

class HeroTextContent extends StatelessWidget {
  static const String resumeUrl =
      'https://drive.google.com/drive/folders/1DKI22wkGIax23KDr8Pd-V0AIpM2Jz6u_?usp=sharing';

  final VoidCallback onViewMyWorkTap;

  const HeroTextContent({super.key, required this.onViewMyWorkTap});

  @override
  Widget build(BuildContext context) {
    final double headlineSize = ResponsiveLayout.value<double>(
      context,
      mobile: 36,
      tablet: 46,
      desktop: 58,
    );
    final double bodySize = ResponsiveLayout.value<double>(
      context,
      mobile: 14.5,
      tablet: 15.5,
      desktop: 16.5,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Role & availability pill
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF004444).withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xFF00FFFF).withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const BlinkingDot(color: Color(0xFF00FF88), size: 8),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  'Flutter Developer @ Eon Systems',
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF00FF88),
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Main Headline
        Text(
          'Building scalable\nmobile apps',
          style: GoogleFonts.poppins(
            fontSize: headlineSize,
            fontWeight: FontWeight.w800,
            height: 1.08,
            letterSpacing: -1.4,
            color: Colors.white,
          ),
        ),
        RichText(
          text: TextSpan(
            style: GoogleFonts.poppins(
              fontSize: headlineSize,
              fontWeight: FontWeight.w800,
              height: 1.08,
              letterSpacing: -1.4,
            ),
            children: const [
              TextSpan(
                text: 'with ',
                style: TextStyle(color: Colors.white),
              ),
              TextSpan(
                text: 'Flutter.',
                style: TextStyle(color: Color(0xFF00FFFF)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

        // Sub-headline
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(
                fontSize: bodySize,
                color: Colors.grey.shade400,
                height: 1.65,
              ),
              children: const [
                TextSpan(text: "I'm "),
                TextSpan(
                  text: 'Md. Roman Dewan',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(
                  text:
                      ', a Flutter Developer building production restaurant POS suites (20+ branches), field-force automation (350+ agents), offline-first architectures, and published ',
                ),
                TextSpan(
                  text: 'pub.dev',
                  style: TextStyle(
                    color: Color(0xFF00FFFF),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(text: ' packages.'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 36),

        // Action Buttons (Wrap prevents narrow viewport overflow)
        Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            HoverActionButton(
              label: 'View My Work',
              icon: Icons.arrow_forward_rounded,
              onTap: onViewMyWorkTap,
              primary: true,
            ),
            HoverActionButton(
              label: 'Get In Touch',
              icon: Icons.arrow_outward_rounded,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => const ContactModal(),
                );
              },
              primary: false,
            ),
          ],
        ),
        const SizedBox(height: 36),

        // Social Links
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 10,
          children: [
            Text(
              'FIND ME ON',
              style: GoogleFonts.poppins(
                color: Colors.grey.shade500,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.8,
              ),
            ),
            const _HoverSocialLink(
              title: 'GitHub',
              url: 'https://github.com/Roman-Dewan',
            ),
            const _HoverSocialLink(
              title: 'LinkedIn',
              url: 'https://www.linkedin.com/in/md-roman-dewan-462a042b6/',
            ),
            const _HoverSocialLink(
              title: 'pub.dev (netly)',
              url: 'https://pub.dev/packages/netly',
            ),
            const _HoverSocialLink(title: 'Resume', url: resumeUrl),
          ],
        ),
      ],
    );
  }
}

class _HoverSocialLink extends StatefulWidget {
  final String title;
  final String url;

  const _HoverSocialLink({required this.title, required this.url});

  @override
  State<_HoverSocialLink> createState() => _HoverSocialLinkState();
}

class _HoverSocialLinkState extends State<_HoverSocialLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => launchExternalUrl(widget.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: _isHovered
                ? const Color(0xFF00FFFF).withValues(alpha: 0.1)
                : Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _isHovered
                  ? const Color(0xFF00FFFF).withValues(alpha: 0.5)
                  : Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: Text(
            widget.title,
            style: GoogleFonts.poppins(
              color: _isHovered ? const Color(0xFF00FFFF) : Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
