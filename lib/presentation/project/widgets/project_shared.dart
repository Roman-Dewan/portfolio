import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Structured portfolio item shared by project cards and the detail dialog.
class PortfolioProject {
  final String title;
  final String subtitle;
  final String category;
  final String platformTag;
  final String description;
  final List<String> highlights;
  final List<String> tags;
  final Color accentColor;
  final IconData icon;
  final String? externalUrl;
  final String? externalLabel;

  const PortfolioProject({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.platformTag,
    required this.description,
    required this.highlights,
    required this.tags,
    required this.accentColor,
    required this.icon,
    this.externalUrl,
    this.externalLabel,
  });
}

Widget buildColoredBadge(String text, Color color) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withValues(alpha: 0.35)),
    ),
    child: Text(
      text,
      style: GoogleFonts.poppins(
        color: color,
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

/// Interactive button with hover arrow slide and text glow.
class InteractiveViewButton extends StatefulWidget {
  final String label;
  final Color accentColor;
  final VoidCallback onTap;

  const InteractiveViewButton({
    super.key,
    this.label = 'View Details',
    required this.accentColor,
    required this.onTap,
  });

  @override
  State<InteractiveViewButton> createState() => _InteractiveViewButtonState();
}

class _InteractiveViewButtonState extends State<InteractiveViewButton> {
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
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: _isHovered
                ? widget.accentColor.withValues(alpha: 0.14)
                : widget.accentColor.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.accentColor.withValues(
                alpha: _isHovered ? 0.7 : 0.28,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  widget.label,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    color: _isHovered ? Colors.white : widget.accentColor,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                transform: Matrix4.translationValues(_isHovered ? 4 : 0, 0, 0),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: _isHovered ? Colors.white : widget.accentColor,
                  size: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
