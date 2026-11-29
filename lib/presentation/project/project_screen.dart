import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/section_tag_name.dart';
import 'widgets/featured_project_card.dart';
import 'widgets/project_card.dart';
import 'widgets/floating_badge.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(mobile: _mobileScreen(), desktop: _desktopScreen());
  }

  Widget _mobileScreen() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
          color: const Color(0xFF050B14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTagName(title: "FEATURED WORK"),
              SizedBox(height: 16.h),
              Text(
                "Apps I've built.",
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
                "Production-grade mobile applications built with Flutter - from concept to deployment.",
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade400,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 32.h),

              // Featured Project (Large Card)
              const FeaturedProjectCard(isMobile: true),
              SizedBox(height: 24.h),

              // Stack of smaller projects
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProjectCard(
                    title: "E-Commerce Platform",
                    description:
                        "Full-featured shopping app with product catalog, cart management, real-time order tracking, and payment gateway integration.",
                    tags: const ["Flutter", "REST API", "BLoC"],
                    themeColor: const Color(0xFFD500F9),
                    isMobile: true,
                  ),
                  SizedBox(height: 24.h),
                  ProjectCard(
                    title: "Task & Project Manager",
                    description:
                        "Intuitive productivity app with Kanban boards, smart reminders, and team collaboration features. Focused on performance and user experience.",
                    tags: const ["Flutter", "Firebase", "BLoC", "Hive"],
                    themeColor: const Color(0xFF00FFFF),
                    isMobile: true,
                  ),
                  SizedBox(height: 24.h),
                  ProjectCard(
                    title: "Weather & Climate Tracker",
                    description:
                        "Beautiful weather application with animated conditions, location-based hourly forecasts, and week-ahead breakdowns.",
                    tags: const [
                      "Flutter",
                      "REST API",
                      "Provider",
                      "Geolocator",
                    ],
                    themeColor: const Color(0xFFFF9100),
                    isMobile: true,
                  ),
                ],
              ),
              SizedBox(height: 64.h),
            ],
          ),
        ),
        // CTA / Footer section
        Container(
          color: const Color(0xFF0A111C),
          child: Center(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  margin: EdgeInsets.only(top: 50.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A111C),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: const Color(0xFF00FFFF).withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    "FLUTTER DEVELOPER",
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF00FFFF),
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                SizedBox(height: 32.h),
                Column(
                  children: [
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          "Built with ",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 32.sp,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: -1.5,
                          ),
                        ),
                        ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Color(0xFF00FFFF), Color(0xFFD500F9)],
                          ).createShader(bounds),
                          child: Text(
                            "Flutter.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 32.sp,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: -1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "Designed for people.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 32.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -1.5,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Text(
                    "Every pixel, every interaction, every feature — crafted with intention.\nFlutter lets me build once and deliver everywhere, without compromise.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade400,
                      fontSize: 12.sp,
                      height: 1.6,
                    ),
                  ),
                ),
                SizedBox(height: 48.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Wrap(
                    spacing: 12.w,
                    runSpacing: 12.h,
                    alignment: WrapAlignment.center,
                    children: const [
                      FloatingBadge(text: "Android", delayMs: 0),
                      FloatingBadge(text: "iOS", delayMs: 150),
                      FloatingBadge(text: "Web", delayMs: 300),
                      FloatingBadge(text: "Desktop", delayMs: 450),
                      FloatingBadge(text: "Cross-Platform", delayMs: 600),
                      FloatingBadge(text: "Single Codebase", delayMs: 750),
                      FloatingBadge(text: "Native Performance", delayMs: 900),
                    ],
                  ),
                ),
                SizedBox(height: 64.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _desktopScreen() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 200.w, vertical: 64.h),
          color: const Color(0xFF050B14), // Matches skills_screen
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTagName(title: "FEATURED WORK"),
              SizedBox(height: 16.h),
              Text(
                "Apps I've built.",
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
                "Production-grade mobile applications built with Flutter - from concept to deployment.",
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade400,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 64.h),

              // Featured Project (Large Card)
              const FeaturedProjectCard(),
              SizedBox(height: 24.h),

              // Grid of smaller projects
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ProjectCard(
                      title: "E-Commerce Platform",
                      description:
                          "Full-featured shopping app with product catalog, cart management, real-time order tracking, and payment gateway integration.",
                      tags: const ["Flutter", "REST API", "BLoC"],
                      themeColor: const Color(0xFFD500F9), // Purple theme
                    ),
                  ),
                  SizedBox(width: 24.w),
                  Expanded(
                    child: ProjectCard(
                      title: "Task & Project Manager",
                      description:
                          "Intuitive productivity app with Kanban boards, smart reminders, and team collaboration features. Focused on performance and user experience.",
                      tags: const ["Flutter", "Firebase", "BLoC", "Hive"],
                      themeColor: const Color(0xFF00FFFF), // Cyan theme
                    ),
                  ),
                  SizedBox(width: 24.w),
                  Expanded(
                    child: ProjectCard(
                      title: "Weather & Climate Tracker",
                      description:
                          "Beautiful weather application with animated conditions, location-based hourly forecasts, and week-ahead breakdowns.",
                      tags: const [
                        "Flutter",
                        "REST API",
                        "Provider",
                        "Geolocator",
                      ],
                      themeColor: const Color(0xFFFF9100), // Orange theme
                    ),
                  ),
                ],
              ),
              SizedBox(height: 120.h),
            ],
          ),
        ),
        // CTA / Footer section
        Container(
          color: Color(0xFF0A111C),
          child: Center(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  margin: EdgeInsets.only(top: 50.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A111C),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: const Color(0xFF00FFFF).withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    "FLUTTER DEVELOPER",
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF00FFFF),
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                SizedBox(height: 32.h),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Built with ",
                          style: GoogleFonts.poppins(
                            fontSize: 56.sp,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: -1.5,
                          ),
                        ),
                        ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Color(0xFF00FFFF), Color(0xFFD500F9)],
                          ).createShader(bounds),
                          child: Text(
                            "Flutter.",
                            style: GoogleFonts.poppins(
                              fontSize: 56.sp,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: -1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "Designed for people.",
                      style: GoogleFonts.poppins(
                        fontSize: 56.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -1.5,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                Text(
                  "Every pixel, every interaction, every feature — crafted with intention.\nFlutter lets me build once and deliver everywhere, without compromise.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade400,
                    fontSize: 14.sp,
                    height: 1.6,
                  ),
                ),
                SizedBox(height: 48.h),
                Wrap(
                  spacing: 16.w,
                  runSpacing: 16.h,
                  alignment: WrapAlignment.center,
                  children: const [
                    FloatingBadge(text: "Android", delayMs: 0),
                    FloatingBadge(text: "iOS", delayMs: 150),
                    FloatingBadge(text: "Web", delayMs: 300),
                    FloatingBadge(text: "Desktop", delayMs: 450),
                    FloatingBadge(text: "Cross-Platform", delayMs: 600),
                    FloatingBadge(text: "Single Codebase", delayMs: 750),
                    FloatingBadge(text: "Native Performance", delayMs: 900),
                  ],
                ),
                SizedBox(height: 80.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
