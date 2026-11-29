import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/core/utils/link_launcher.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool isMobile = width < ResponsiveLayout.mobileBreakpoint;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveLayout.horizontalPaddingForWidth(width),
        vertical: 28,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF050B14),
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: ResponsiveLayout.maxContentWidth,
          ),
          child: SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: isMobile
                  ? WrapAlignment.center
                  : WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 24,
              runSpacing: 12,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 4,
                  children: [
                    Text(
                      '< RD />',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF00FFFF),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
                    Text(
                      'Md. Roman Dewan · Flutter Developer',
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade500,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const _FooterLinksRow(),
                Text(
                  'Dhaka, Bangladesh · Built with Flutter · 2026',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FooterLinksRow extends StatelessWidget {
  const _FooterLinksRow();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: const [
        _FooterLink(label: 'GitHub', url: 'https://github.com/Roman-Dewan'),
        _FooterLink(
          label: 'LinkedIn',
          url: 'https://www.linkedin.com/in/md-roman-dewan-462a042b6/',
        ),
        _FooterLink(label: 'netly', url: 'https://pub.dev/packages/netly'),
        _FooterLink(
          label: 'posprint_kit',
          url: 'https://pub.dev/packages/posprint_kit',
        ),
      ],
    );
  }
}

class _FooterLink extends StatefulWidget {
  final String label;
  final String url;

  const _FooterLink({required this.label, required this.url});

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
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
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 160),
          style: GoogleFonts.poppins(
            color: _isHovered ? const Color(0xFF00FFFF) : Colors.grey.shade500,
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}
