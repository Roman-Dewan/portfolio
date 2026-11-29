import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/widgets/blinking_dot.dart';

class SectionTagName extends StatelessWidget {
  final String title;

  const SectionTagName({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const BlinkingDot(),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            title.toUpperCase(),
            style: GoogleFonts.poppins(
              color: const Color(0xFF00FFFF),
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.8,
            ),
          ),
        ),
      ],
    );
  }
}
