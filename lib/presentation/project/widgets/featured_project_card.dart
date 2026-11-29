import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/widgets/hover_effects.dart';
import 'project_detail_modal.dart';
import 'project_shared.dart';

class FeaturedProjectCard extends StatelessWidget {
  final PortfolioProject project;

  const FeaturedProjectCard({super.key, required this.project});

  void _openDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ProjectDetailModal(project: project),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.sizeOf(context).width < 600;
    return HoverSurfaceCard(
      accentColor: project.accentColor,
      onTap: () => _openDetails(context),
      padding: EdgeInsets.all(isMobile ? 20 : 28),
      borderRadius: 24,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool wide = constraints.maxWidth >= 780;
          final details = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  buildColoredBadge(project.category, project.accentColor),
                  buildColoredBadge(project.platformTag, Colors.grey.shade300),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                project.title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: wide ? 30 : 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                project.subtitle,
                style: GoogleFonts.poppins(
                  color: project.accentColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                project.description,
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade300,
                  fontSize: 14.5,
                  height: 1.65,
                ),
              ),
              const SizedBox(height: 22),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: project.tags
                    .map(
                      (tag) => HoverChip(
                        label: tag,
                        accentColor: project.accentColor,
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 24),
              InteractiveViewButton(
                label: 'Explore Architecture',
                accentColor: project.accentColor,
                onTap: () => _openDetails(context),
              ),
            ],
          );

          if (!wide) return details;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(flex: 6, child: details),
              const SizedBox(width: 36),
              Expanded(flex: 4, child: _buildIllustration()),
            ],
          );
        },
      ),
    );
  }

  Widget _buildIllustration() {
    return Container(
      height: 280,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildFeatureBubble(
            Icons.location_on_rounded,
            const Color(0xFF00FFFF),
            'Live Donor Radar · Maps API',
          ),
          const SizedBox(height: 14),
          _buildFeatureBubble(
            Icons.notifications_active_rounded,
            Colors.amberAccent,
            'Instant FCM Request Alerts',
          ),
          const SizedBox(height: 14),
          _buildFeatureBubble(
            Icons.forum_rounded,
            const Color(0xFF00FF88),
            'Real-Time Chat & BLoC Match',
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureBubble(IconData icon, Color color, String label) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF0A101B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
