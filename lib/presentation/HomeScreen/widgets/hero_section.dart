import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'hero_text_content.dart';
import 'app_mockup_display.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewMyWorkTap;

  const HeroSection({super.key, required this.onViewMyWorkTap});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: Padding(
        padding: EdgeInsets.only(
          left: 24.w,
          right: 24.w,
          bottom: 24.h,
          top: 8.h,
        ),
        child: HeroTextContent(onViewMyWorkTap: onViewMyWorkTap),
      ),
      desktop: Padding(
        padding: EdgeInsets.symmetric(horizontal: 200.w, vertical: 48.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Left side: Text Content
            Expanded(
              flex: 1,
              child: HeroTextContent(onViewMyWorkTap: onViewMyWorkTap),
            ),

            // Right side: App Mockup
            Expanded(flex: 1, child: AppMockupDisplay()),
          ],
        ),
      ),
    );
  }
}
