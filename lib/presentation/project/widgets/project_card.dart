import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/utils/link_launcher.dart';
import 'package:roman_portfolio/widgets/hover_effects.dart';
import 'project_detail_modal.dart';
import 'project_shared.dart';

class ProjectCard extends StatelessWidget {
  final PortfolioProject project;

  const ProjectCard({super.key, required this.project});

  void _openDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ProjectDetailModal(project: project),
    );
  }

  @override
  Widget build(BuildContext context) {
    return HoverSurfaceCard(
      accentColor: project.accentColor,
      onTap: () => _openDetails(context),
      padding: const EdgeInsets.all(24),
      borderRadius: 20,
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
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: project.accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: project.accentColor.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Icon(
                    project.icon,
                    color: project.accentColor,
                    size: 20,
                  ),
                ),
                buildColoredBadge(project.category, project.accentColor),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            project.title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            project.subtitle,
            style: GoogleFonts.poppins(
              color: project.accentColor,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            project.description,
            style: GoogleFonts.poppins(
              color: Colors.grey.shade400,
              fontSize: 13.5,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: project.tags
                .map(
                  (tag) => HoverChip(
                    label: tag,
                    accentColor: project.accentColor,
                    fontSize: 11.5,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              InteractiveViewButton(
                label: 'View Details',
                accentColor: project.accentColor,
                onTap: () => _openDetails(context),
              ),
              if (project.externalUrl != null)
                InteractiveViewButton(
                  label: project.externalLabel ?? 'Open Link',
                  accentColor: Colors.white,
                  onTap: () => launchExternalUrl(project.externalUrl!),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
