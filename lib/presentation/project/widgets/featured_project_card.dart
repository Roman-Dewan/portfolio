import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'project_shared.dart';

class FeaturedProjectCard extends StatefulWidget {
  const FeaturedProjectCard({super.key});

  @override
  State<FeaturedProjectCard> createState() => _FeaturedProjectCardState();
}

class _FeaturedProjectCardState extends State<FeaturedProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: EdgeInsets.all(48.w),
        decoration: BoxDecoration(
          color: _isHovered
              ? const Color(0xFF00FFFF).withValues(alpha: 0.03)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: _isHovered
                ? const Color(0xFF00FFFF).withValues(alpha: 0.3)
                : Colors.white.withValues(alpha: 0.05),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      buildColoredBadge(
                        "Social / Messaging",
                        const Color(0xFF00FFFF),
                      ),
                      SizedBox(width: 12.w),
                      buildColoredBadge("Native App", Colors.grey.shade400),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    "Real-Time Chat App",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    "Production-grade messaging application with real-time sync, push notifications, media sharing, and end-to-end encrypted conversations built entirely in Flutter.",
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade400,
                      fontSize: 14.sp,
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    "ROLE",
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade600,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "Lead Flutter Developer",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 32.h),
                  Wrap(
                    spacing: 12.w,
                    runSpacing: 12.h,
                    children: [
                      "Flutter",
                      "Firebase",
                      "FireStore",
                      "FCM",
                      "Provider",
                    ].map((t) => buildBadge(t)).toList(),
                  ),
                  SizedBox(height: 32.h),
                  buildViewProjectBtn(const Color(0xFF00FFFF)),
                ],
              ),
            ),
            SizedBox(width: 48.w),
            Expanded(flex: 4, child: _buildIllustration()),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return Container(
      height: 300.h,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildFloatingBubble(
              Icons.chat_bubble_outline,
              Colors.white,
              120.w,
            ),
            SizedBox(height: 16.h),
            _buildFloatingBubble(
              Icons.notifications_active_outlined,
              Colors.yellow,
              150.w,
            ),
            SizedBox(height: 16.h),
            _buildFloatingBubble(Icons.mic_none_outlined, Colors.grey, 100.w),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingBubble(IconData icon, Color color, double width) {
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0F18),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Container(
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
