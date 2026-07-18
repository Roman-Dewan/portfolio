import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: _buildMobileAppBar(),
      desktop: _buildDesktopAppBar(),
    );
  }

  Widget _buildMobileAppBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Text(
            '< RD />',
            style: TextStyle(
              color: const Color(0xFF00FFFF),
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          // Menu Icon
          Icon(Icons.menu, color: Colors.white, size: 28.sp),
        ],
      ),
    );
  }

  Widget _buildDesktopAppBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 200.w, vertical: 24.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Text(
            '< RD />',
            style: TextStyle(
              color: const Color(0xFF00FFFF),
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),

          // Navigation Links
          Row(
            children: [
              _buildNavLink('Home', isActive: true),
              _buildNavLink('About'),
              _buildNavLink('Skills'),
              _buildNavLink('Projects'),
              _buildNavLink('Contact'),
            ],
          ),

          // Hire Me Button
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: const Color(0xFF004444).withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(30.r),
              border: Border.all(
                color: const Color(0xFF00FFFF).withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00FFFF),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 8.w),
                const Text(
                  'Hire Me',
                  style: TextStyle(
                    color: Color(0xFF00FFFF),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavLink(String title, {bool isActive = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Text(
        title,
        style: TextStyle(
          color: isActive ? const Color(0xFF00FFFF) : Colors.grey.shade400,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          fontSize: 16.sp,
        ),
      ),
    );
  }
}
