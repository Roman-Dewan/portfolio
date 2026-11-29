import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/utils/link_launcher.dart';
import 'package:roman_portfolio/widgets/hover_effects.dart';

class ContactInfoCard extends StatelessWidget {
  final String title;
  final String value;
  final String? url;
  final IconData? icon;

  const ContactInfoCard({
    super.key,
    required this.title,
    required this.value,
    this.url,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return HoverSurfaceCard(
      onTap: url != null ? () => launchExternalUrl(url!) : null,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade500,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
              if (url != null)
                Icon(
                  icon ?? Icons.arrow_outward_rounded,
                  color: const Color(0xFF00FFFF).withValues(alpha: 0.75),
                  size: 16,
                ),
            ],
          ),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
