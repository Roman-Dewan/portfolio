import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/contact_modal.dart';

class CustomAppBar extends StatelessWidget {
  final bool isScrolled;
  final String activeSection;
  final Function(String)? onNavTap;

  const CustomAppBar({
    super.key,
    this.isScrolled = false,
    this.activeSection = 'Home',
    this.onNavTap,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: _buildMobileAppBar(context),
      desktop: _buildDesktopAppBar(context),
    );
  }

  Widget _buildMobileAppBar(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      color: isScrolled ? const Color(0xFF050B14) : Colors.transparent,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => onNavTap?.call('Home'),
              child: Text(
                '< RD />',
                style: GoogleFonts.poppins(
                  color: const Color(0xFF00FFFF),
                  fontSize: 12.sp, // Made even smaller
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
          // Navigation Links
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildMobileNavLink('Home', isActive: activeSection == 'Home'),
                _buildMobileNavLink(
                  'About',
                  isActive: activeSection == 'About',
                ),
                _buildMobileNavLink(
                  'Skills',
                  isActive: activeSection == 'Skills',
                ),
                _buildMobileNavLink(
                  'Projects',
                  isActive: activeSection == 'Projects',
                ),
                _buildMobileNavLink(
                  'Contact',
                  isActive: activeSection == 'Contact',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopAppBar(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      color: isScrolled ? const Color(0xFF050B14) : Colors.transparent,
      padding: EdgeInsets.symmetric(horizontal: 200.w, vertical: 24.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => onNavTap?.call('Home'),
              child: Text(
                '< RD />',
                style: GoogleFonts.poppins(
                  color: const Color(0xFF00FFFF),
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),

          // Navigation Links Container
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: Colors.white.withValues(
                alpha: 0.03,
              ), // Subtle background without border
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildNavLink('Home', isActive: activeSection == 'Home'),
                _buildNavLink('About', isActive: activeSection == 'About'),
                _buildNavLink('Skills', isActive: activeSection == 'Skills'),
                _buildNavLink(
                  'Projects',
                  isActive: activeSection == 'Projects',
                ),
                _buildNavLink('Contact', isActive: activeSection == 'Contact'),
              ],
            ),
          ),

          // Hire Me Button
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => const ContactModal(),
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: const Color(
                    0xFF00FFFF,
                  ).withValues(alpha: 0.08), // Dark cyan pill background
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6.w,
                      height: 6.w,
                      decoration: const BoxDecoration(
                        color: Color(0xFF00FFFF),
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Hire Me',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF00FFFF),
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavLink(String title, {bool isActive = false}) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => onNavTap?.call(title),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          decoration: isActive
              ? BoxDecoration(
                  color: const Color(
                    0xFF00FFFF,
                  ).withValues(alpha: 0.08), // Match active item to button bg
                  borderRadius: BorderRadius.circular(30.r),
                )
              : null,
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: isActive ? const Color(0xFF00FFFF) : Colors.grey.shade400,
              fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
              fontSize: 14.sp,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileNavLink(String title, {bool isActive = false}) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => onNavTap?.call(title),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 2.w),
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
          decoration: isActive
              ? BoxDecoration(
                  color: const Color(0xFF00FFFF).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16.r),
                )
              : null,
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: isActive ? const Color(0xFF00FFFF) : Colors.grey.shade400,
              fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
              fontSize: 10.sp, // Smaller text to fit one line
            ),
          ),
        ),
      ),
    );
  }
}
