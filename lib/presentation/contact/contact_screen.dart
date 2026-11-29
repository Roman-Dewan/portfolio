import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/contact_modal.dart';
import 'package:roman_portfolio/widgets/hover_effects.dart';
import 'package:roman_portfolio/widgets/section_tag_name.dart';
import 'widgets/contact_info_card.dart';
import 'widgets/footer.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  static const String resumeUrl =
      'https://drive.google.com/drive/folders/1DKI22wkGIax23KDr8Pd-V0AIpM2Jz6u_?usp=sharing';

  static const List<({String title, String value, String url, IconData icon})>
  _cards = [
    (
      title: 'EMAIL',
      value: 'roman.dewan18@gmail.com',
      url:
          'https://mail.google.com/mail/?view=cm&fs=1&to=roman.dewan18@gmail.com',
      icon: Icons.email_outlined,
    ),
    (
      title: 'PHONE',
      value: '+880 1521738765',
      url: 'tel:+8801521738765',
      icon: Icons.phone_outlined,
    ),
    (
      title: 'GITHUB',
      value: 'github.com/Roman-Dewan',
      url: 'https://github.com/Roman-Dewan',
      icon: Icons.code_rounded,
    ),
    (
      title: 'LINKEDIN',
      value: 'md-roman-dewan',
      url: 'https://www.linkedin.com/in/md-roman-dewan-462a042b6/',
      icon: Icons.work_outline_rounded,
    ),
    (
      title: 'RESUME',
      value: 'View Resume (Drive)',
      url: resumeUrl,
      icon: Icons.description_outlined,
    ),
    (
      title: 'LOCATION',
      value: 'Dhaka, Bangladesh',
      url: 'https://roman-dewan.github.io',
      icon: Icons.location_on_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double titleSize = ResponsiveLayout.value<double>(
      context,
      mobile: 34,
      tablet: 46,
      desktop: 58,
    );

    return Column(
      children: [
        SectionContainer(
          backgroundColor: const Color(0xFF050B14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTagName(title: 'GET IN TOUCH'),
              const SizedBox(height: 18),
              RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(
                    fontSize: titleSize,
                    fontWeight: FontWeight.w800,
                    height: 1.1,
                    letterSpacing: -1.4,
                    color: Colors.white,
                  ),
                  children: const [
                    TextSpan(text: 'Have an app idea or\n'),
                    TextSpan(
                      text: 'a team to build with?',
                      style: TextStyle(color: Color(0xFF00FFFF)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Text(
                  "Let's create something reliable, scalable, and thoughtfully engineered. Always open to collaborating on ambitious Flutter apps, POS systems, or open-source tooling.",
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade400,
                    fontSize: 15.5,
                    height: 1.65,
                  ),
                ),
              ),
              const SizedBox(height: 36),
              HoverActionButton(
                label: 'Say hello',
                icon: Icons.arrow_forward_rounded,
                primary: true,
                borderRadius: 30,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 15,
                ),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => const ContactModal(),
                  );
                },
              ),
              const SizedBox(height: 52),
              LayoutBuilder(
                builder: (context, constraints) {
                  final double width = constraints.maxWidth;
                  final int columns = width < 560 ? 1 : (width < 940 ? 2 : 3);
                  const double spacing = 16;
                  final double cardWidth =
                      (width - spacing * (columns - 1)) / columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: _cards.map((card) {
                      return SizedBox(
                        width: cardWidth,
                        child: ContactInfoCard(
                          title: card.title,
                          value: card.value,
                          url: card.url,
                          icon: card.icon,
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
        const Footer(),
      ],
    );
  }
}
