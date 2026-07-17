import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeroTextContent extends StatelessWidget {
  const HeroTextContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Available for opportunities badge
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: const Color(0xFF004444).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: const Color(0xFF00FFFF).withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8.w,
                height: 8.w,
                decoration: const BoxDecoration(
                  color: Color(0xFF00FF00), // Green dot
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                'Available for opportunities',
                style: TextStyle(
                  color: const Color(0xFF00FF00),
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),

        // Main Headline
        Text(
          'Building mobile\nexperiences',
          style: GoogleFonts.poppins(
            fontSize: 64.sp,
            fontWeight: FontWeight.w800,
            height: 1.1,
            letterSpacing: -1.5,
          ),
        ),
        RichText(
          text: TextSpan(
            style: GoogleFonts.poppins(
              fontSize: 64.sp,
              fontWeight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -1.5,
            ),
            children: const [
              TextSpan(
                text: 'with ',
                style: TextStyle(color: Colors.white),
              ),
              TextSpan(
                text: 'Flutter.',
                style: TextStyle(color: Color(0xFF00FFFF)),
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),

        // Sub-headline
        SizedBox(
          width: 500.w,
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(
                fontSize: 16.sp,
                color: Colors.grey.shade400,
                height: 1.5,
              ),
              children: const [
                TextSpan(text: "I'm "),
                TextSpan(
                  text: 'Md. Roman Dewan',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text:
                      ', a Flutter Developer focused on building scalable, beautiful, and production-ready mobile applications.',
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 48.h),

        // Action Buttons
        Row(
          children: [
            // View My Work Button
            Container(
              padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: const Color(0xFF00FFFF),
                borderRadius: BorderRadius.circular(8.r),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00FFFF).withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text(
                    'View My Work',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(Icons.arrow_forward, color: Colors.black, size: 20.sp),
                ],
              ),
            ),
            SizedBox(width: 24.w),

            // Get In Touch Button
            Container(
              padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: Colors.grey.shade800),
              ),
              child: Row(
                children: [
                  Text(
                    'Get In Touch',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(Icons.arrow_outward, color: Colors.white, size: 20.sp),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 64.h),

        // Social Links
        Row(
          children: [
            Text(
              'FIND ME ON',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            SizedBox(width: 16.w),
            _buildSocialLink('GitHub'),
            SizedBox(width: 16.w),
            _buildSocialLink('LinkedIn'),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialLink(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
        decoration: TextDecoration.underline,
        decorationColor: Colors.grey,
      ),
    );
  }
}
