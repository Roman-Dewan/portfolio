import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'project_shared.dart';

class ProjectCard extends StatefulWidget {
  final String title;
  final String description;
  final List<String> tags;
  final Color themeColor;
  final bool isMobile;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.tags,
    required this.themeColor,
    this.isMobile = false,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(widget.isMobile ? 16.w : 32.w),
        decoration: BoxDecoration(
          color: _isHovered
              ? widget.themeColor.withValues(alpha: 0.03)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: _isHovered
                ? widget.themeColor.withValues(alpha: 0.3)
                : Colors.white.withValues(alpha: 0.05),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildMockAppIcon(Icons.widgets_outlined, widget.themeColor),
                SizedBox(width: 8.w),
                _buildMockAppIcon(Icons.layers_outlined, Colors.grey),
                SizedBox(width: 8.w),
                _buildMockAppIcon(Icons.analytics_outlined, Colors.grey),
              ],
            ),
            SizedBox(height: 24.h),
            Text(
              widget.title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              widget.description,
              style: GoogleFonts.poppins(
                color: Colors.grey.shade400,
                fontSize: 12.sp,
                height: 1.6,
              ),
            ),
            SizedBox(height: 24.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: widget.tags.map((t) => buildBadge(t)).toList(),
            ),
            SizedBox(height: 32.h),
            buildViewProjectBtn(widget.themeColor),
          ],
        ),
      ),
    );
  }

  Widget _buildMockAppIcon(IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Icon(icon, color: color, size: 16.sp),
    );
  }
}
