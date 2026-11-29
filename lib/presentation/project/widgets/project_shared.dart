import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

Widget buildColoredBadge(String text, Color color) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(20.r),
      border: Border.all(color: color.withValues(alpha: 0.3)),
    ),
    child: Text(
      text,
      style: GoogleFonts.poppins(
        color: color,
        fontSize: 10.sp,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

Widget buildBadge(String text) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
    decoration: BoxDecoration(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(8.r),
      border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
    ),
    child: Text(
      text,
      style: GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 11.sp,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}

Widget buildViewProjectBtn(Color hoverColor) {
  return MouseRegion(
    cursor: SystemMouseCursors.click,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "View Project",
          style: GoogleFonts.poppins(
            color: hoverColor,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: 8.w),
        Icon(Icons.arrow_forward, color: hoverColor, size: 16.sp),
      ],
    ),
  );
}
