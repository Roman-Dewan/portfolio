import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/utils/link_launcher.dart';
import 'package:roman_portfolio/widgets/hover_effects.dart';
import 'project_shared.dart';

class ProjectDetailModal extends StatelessWidget {
  final PortfolioProject project;

  const ProjectDetailModal({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF0E1624),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: project.accentColor.withValues(alpha: 0.28)),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        buildColoredBadge(
                          project.category,
                          project.accentColor,
                        ),
                        buildColoredBadge(
                          project.platformTag,
                          Colors.grey.shade300,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  _CloseIconButton(onTap: () => Navigator.of(context).pop()),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                project.title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                project.subtitle,
                style: GoogleFonts.poppins(
                  color: project.accentColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                project.description,
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade300,
                  fontSize: 14.5,
                  height: 1.65,
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'KEY IMPLEMENTATION HIGHLIGHTS',
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade500,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.6,
                ),
              ),
              const SizedBox(height: 12),
              ...project.highlights.map(
                (item) => Padding(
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
                            color: project.accentColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          item,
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
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: project.tags
                    .map(
                      (tag) => HoverChip(
                        label: tag,
                        accentColor: project.accentColor,
                        fontSize: 12,
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 28),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.end,
                children: [
                  if (project.externalUrl != null)
                    HoverActionButton(
                      label: project.externalLabel ?? 'Open Link',
                      icon: Icons.open_in_new_rounded,
                      accentColor: project.accentColor,
                      primary: true,
                      onTap: () => launchExternalUrl(project.externalUrl!),
                    ),
                  HoverActionButton(
                    label: 'GitHub Profile',
                    icon: Icons.code_rounded,
                    accentColor: project.accentColor,
                    primary: project.externalUrl == null,
                    onTap: () =>
                        launchExternalUrl('https://github.com/Roman-Dewan'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CloseIconButton extends StatefulWidget {
  final VoidCallback onTap;

  const _CloseIconButton({required this.onTap});

  @override
  State<_CloseIconButton> createState() => _CloseIconButtonState();
}

class _CloseIconButtonState extends State<_CloseIconButton> {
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
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _isHovered
                ? Colors.white.withValues(alpha: 0.14)
                : Colors.white.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.close, color: Colors.white70, size: 18),
        ),
      ),
    );
  }
}
