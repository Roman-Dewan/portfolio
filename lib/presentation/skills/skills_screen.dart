import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/blinking_dot.dart';
import 'package:roman_portfolio/widgets/section_tag_name.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(mobile: _mobileScreen(), desktop: _desktopScreen());
  }

  Widget _mobileScreen() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
      color: const Color(0xFF0A111C),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTagName(title: "Flutter Toolbox"),
          SizedBox(height: 16.h),
          Text(
            "Technologies I work with.",
            style: GoogleFonts.poppins(
              fontSize: 32.sp,
              fontWeight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -1,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            "A comprehensive look around Flutter and mobile-first development.",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade400,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 32.h),
          _buildSkillCard(
            "FLUTTER & DART",
            ["Flutter", "Dart", "Widget Tree", "Custom Paint", "Animations"],
            const Color(0xFF00FFFF),
            isMobile: true,
          ),
          SizedBox(height: 16.h),
          _buildSkillCard(
            "STATE MANAGEMENT",
            ["Provider", "GetIt", "BLoC", "Riverpod"],
            const Color(0xFFD500F9),
            isMobile: true,
          ),
          SizedBox(height: 16.h),
          _buildSkillCard(
            "ARCHITECTURE",
            ["Clean Architecture", "MVVM", "Repository Pattern", "DI"],
            const Color(0xFF00FFFF),
            isMobile: true,
          ),
          SizedBox(height: 16.h),
          _buildSkillCard(
            "BACKEND & SERVICES",
            ["Firebase", "REST API", "Dio", "FireStore", "FCM"],
            const Color(0xFFFF9100),
            isMobile: true,
          ),
          SizedBox(height: 16.h),
          _buildSkillCard(
            "DEV TOOLS",
            ["Git", "Android Studio", "VS Code", "Postman"],
            const Color(0xFF76FF03),
            isMobile: true,
          ),
          SizedBox(height: 16.h),
          _buildSkillCard(
            "CORE CS",
            ["Data Structures", "Algorithms", "OOP", "SQL"],
            Colors.grey.shade400,
            isMobile: true,
          ),
        ],
      ),
    );
  }

  Widget _desktopScreen() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 200.w, vertical: 64.h),
      color: const Color(0xFF0A111C),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTagName(title: "Flutter Toolbox"),
          SizedBox(height: 16.h),
          Text(
            "Technologies I work with.",
            style: GoogleFonts.poppins(
              fontSize: 48.sp,
              fontWeight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -1,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            "A comprehensive look around Flutter and mobile-first development.",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade400,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 64.h),

          // Row 1
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildSkillCard("FLUTTER & DART", [
                  "Flutter",
                  "Dart",
                  "Widget Tree",
                  "Custom Paint",
                  "Animations",
                ], const Color(0xFF00FFFF)),
              ),
              SizedBox(width: 24.w),
              Expanded(
                child: _buildSkillCard("STATE MANAGEMENT", [
                  "Provider",
                  "GetIt",
                  "BLoC",
                  "Riverpod",
                ], const Color(0xFFD500F9)),
              ),
              SizedBox(width: 24.w),
              Expanded(
                child: _buildSkillCard("ARCHITECTURE", [
                  "Clean Architecture",
                  "MVVM",
                  "Repository Pattern",
                  "DI",
                ], const Color(0xFF00FFFF)),
              ),
            ],
          ),
          SizedBox(height: 24.h),

          // Row 2
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildSkillCard("BACKEND & SERVICES", [
                  "Firebase",
                  "REST API",
                  "Dio",
                  "FireStore",
                  "FCM",
                ], const Color(0xFFFF9100)),
              ),
              SizedBox(width: 24.w),
              Expanded(
                child: _buildSkillCard("DEV TOOLS", [
                  "Git",
                  "Android Studio",
                  "VS Code",
                  "Postman",
                ], const Color(0xFF76FF03)),
              ),
              SizedBox(width: 24.w),
              Expanded(
                child: _buildSkillCard("CORE CS", [
                  "Data Structures",
                  "Algorithms",
                  "OOP",
                  "SQL",
                ], Colors.grey.shade400),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCard(
    String category,
    List<String> skills,
    Color themeColor, {
    bool isMobile = false,
  }) {
    return _SkillCard(
      category: category,
      skills: skills,
      themeColor: themeColor,
      isMobile: isMobile,
    );
  }
}

class _SkillCard extends StatefulWidget {
  final String category;
  final List<String> skills;
  final Color themeColor;
  final bool isMobile;

  const _SkillCard({
    required this.category,
    required this.skills,
    required this.themeColor,
    this.isMobile = false,
  });

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(widget.isMobile ? 16.w : 24.w),
        decoration: BoxDecoration(
          color: _isHovered
              ? widget.themeColor.withValues(alpha: 0.05)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: _isHovered
                ? widget.themeColor.withValues(alpha: 0.5)
                : Colors.white.withValues(alpha: 0.05),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                BlinkingDot(color: widget.themeColor),
                SizedBox(width: 8.w),
                Text(
                  widget.category,
                  style: TextStyle(
                    color: widget.themeColor,
                    fontSize: widget.isMobile ? 10.sp : 12.sp,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: widget.skills
                  .map(
                    (skill) => _SkillBadge(
                      text: skill,
                      themeColor: widget.themeColor,
                      isMobile: widget.isMobile,
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillBadge extends StatelessWidget {
  final String text;
  final Color themeColor;
  final bool isMobile;

  const _SkillBadge({
    required this.text,
    required this.themeColor,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12.w : 16.w,
        vertical: isMobile ? 6.h : 8.h,
      ),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: themeColor.withValues(
            alpha: 0.4,
          ), // Always show colored border
        ),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          color: Colors.white, // White text
          fontSize: isMobile ? 10.sp : 12.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
