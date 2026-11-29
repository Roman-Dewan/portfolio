import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/section_tag_name.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(mobile: _mobileScreen(), desktop: _desktopScreen());
  }

  Widget _mobileScreen() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      color: const Color(0xFF050B14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SectionTagName(title: "ABOUT ME"),
          SizedBox(height: 16.h),
          Text(
            "More than just",
            style: GoogleFonts.poppins(
              fontSize: 32.sp,
              fontWeight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -1,
              color: Colors.white,
            ),
          ),
          Text(
            "writing code.",
            style: GoogleFonts.poppins(
              fontSize: 32.sp,
              fontWeight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -1,
              color: const Color(0xFF00FFFF),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            "I am a highly motivated Flutter Developer currently pursuing a B.Sc. in CSE at Uttara University. I have a strong passion for developing beautiful, efficient cross-platform mobile apps with a focus on clean architecture and real-world impact.",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade400,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              height: 1.8,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            "I love tackling complex problems — from API integration and Firebase backend design to advanced state management and performance optimization. Consistent in self-learning with regular practice on LeetCode and Codeforces.",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade400,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              height: 1.8,
            ),
          ),
          SizedBox(height: 32.h),
          Text(
            "CURRENTLY EXPLORING",
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          SizedBox(height: 16.h),
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: [
              _buildExplorationPill(
                "Advanced State Management Architecture",
                isMobile: true,
              ),
              _buildExplorationPill(
                "High-Performance CanvasKit Animations",
                isMobile: true,
              ),
            ],
          ),
          SizedBox(height: 48.h),
          // Stats section
          const _StatsContainer(isMobile: true),
        ],
      ),
    );
  }

  Widget _desktopScreen() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 200.w, vertical: 24.h),
      color: const Color(0xFF050B14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SectionTagName(title: "ABOUT ME"),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // left side
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),
                  Text(
                    "More than just",
                    style: GoogleFonts.poppins(
                      fontSize: 48.sp,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                      letterSpacing: -1,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "writing code.",
                    style: GoogleFonts.poppins(
                      fontSize: 48.sp,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                      letterSpacing: -1,
                      color: const Color(0xFF00FFFF),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // right side
              SizedBox(
                width: 500.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "I am a highly motivated Flutter Developer currently pursuing a B.Sc. in CSE at Uttara University. I have a strong passion for developing beautiful, efficient cross-platform mobile apps with a focus on clean architecture and real-world impact.",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade400,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.8,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      "I love tackling complex problems — from API integration and Firebase backend design to advanced state management and performance optimization. Consistent in self-learning with regular practice on LeetCode and Codeforces.",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade400,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.8,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    Text(
                      "CURRENTLY EXPLORING",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Wrap(
                      spacing: 16.w,
                      runSpacing: 16.h,
                      children: [
                        _buildExplorationPill(
                          "Advanced State Management Architecture",
                        ),
                        _buildExplorationPill(
                          "High-Performance CanvasKit Animations",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 64.h),
          // Stats section
          const _StatsContainer(),
        ],
      ),
    );
  }

  Widget _buildExplorationPill(String text, {bool isMobile = false}) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12.w : 16.w,
        vertical: isMobile ? 6.h : 8.h,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF004444).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: const Color(0xFF00FFFF).withValues(alpha: 0.3),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: const Color(0xFF00FFFF),
          fontSize: isMobile ? 10.sp : 12.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _StatsContainer extends StatefulWidget {
  final bool isMobile;
  const _StatsContainer({this.isMobile = false});

  @override
  State<_StatsContainer> createState() => _StatsContainerState();
}

class _StatsContainerState extends State<_StatsContainer> {
  bool _isHovered = false;

  Widget _buildStatItem(String value, String label, {bool isMobile = false}) {
    return Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            color: const Color(0xFF00FFFF),
            fontSize: isMobile ? 36.sp : 48.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.grey,
            fontSize: isMobile ? 12.sp : 14.sp,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 48.w),
        decoration: BoxDecoration(
          color: _isHovered
              ? const Color(0xFF00FFFF).withValues(alpha: 0.05)
              : Colors.transparent, // Like the skill cards
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: _isHovered
                ? const Color(0xFF00FFFF).withValues(alpha: 0.5)
                : Colors.white.withValues(alpha: 0.05),
          ),
        ),
        child: widget.isMobile
            ? Column(
                children: [
                  _buildStatItem("1+", "Years Experience", isMobile: true),
                  SizedBox(height: 24.h),
                  Container(
                    width: 60.w,
                    height: 1,
                    color: Colors.grey.withValues(alpha: 0.2),
                  ),
                  SizedBox(height: 24.h),
                  _buildStatItem("5+", "Major Projects", isMobile: true),
                  SizedBox(height: 24.h),
                  Container(
                    width: 60.w,
                    height: 1,
                    color: Colors.grey.withValues(alpha: 0.2),
                  ),
                  SizedBox(height: 24.h),
                  _buildStatItem("120+", "LeetCode Solved", isMobile: true),
                  SizedBox(height: 24.h),
                  Container(
                    width: 60.w,
                    height: 1,
                    color: Colors.grey.withValues(alpha: 0.2),
                  ),
                  SizedBox(height: 24.h),
                  _buildStatItem("85+", "Codeforces Solved", isMobile: true),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatItem("1+", "Years Experience"),
                  Container(
                    width: 1,
                    height: 60.h,
                    color: Colors.grey.withValues(alpha: 0.2),
                  ),
                  _buildStatItem("5+", "Major Projects"),
                  Container(
                    width: 1,
                    height: 60.h,
                    color: Colors.grey.withValues(alpha: 0.2),
                  ),
                  _buildStatItem("120+", "LeetCode Solved"),
                  Container(
                    width: 1,
                    height: 60.h,
                    color: Colors.grey.withValues(alpha: 0.2),
                  ),
                  _buildStatItem("85+", "Codeforces Solved"),
                ],
              ),
      ),
    );
  }
}
