import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/section_tag_name.dart';
import 'package:roman_portfolio/widgets/contact_modal.dart';
import 'widgets/contact_info_card.dart';
import 'widgets/footer.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 48.h),
            color: const Color(0xFF050B14),
            child: _buildContent(context, isMobile: true),
          ),
          const Footer(),
        ],
      ),
      desktop: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 200.w, vertical: 120.h),
            color: const Color(0xFF050B14),
            child: _buildContent(context, isMobile: false),
          ),
          const Footer(),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, {bool isMobile = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTagName(title: "GET IN TOUCH"),
        SizedBox(height: isMobile ? 16.h : 24.h),
        RichText(
          text: TextSpan(
            style: GoogleFonts.poppins(
              fontSize: isMobile ? 40.sp : 64.sp,
              fontWeight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -1.5,
              color: Colors.white,
            ),
            children: const [
              TextSpan(text: "Have an app idea or\n"),
              TextSpan(
                text: "a team to build with?",
                style: TextStyle(color: Color(0xFF00FFFF)),
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        SizedBox(
          width: isMobile ? double.infinity : 600.w,
          child: Text(
            "Let's create something useful, scalable, and beautifully engineered. I'm currently open to new opportunities and collaborations.",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade400,
              fontSize: isMobile ? 14.sp : 16.sp,
              fontWeight: FontWeight.w400,
              height: 1.6,
            ),
          ),
        ),
        SizedBox(height: 48.h),
        _buildSayHelloButton(),
        SizedBox(height: isMobile ? 48.h : 80.h),
        isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const ContactInfoCard(
                    title: "EMAIL",
                    value: "roman.dewan18@gmail.com",
                    url:
                        "https://mail.google.com/mail/?view=cm&fs=1&to=roman.dewan18@gmail.com",
                    isMobile: true,
                  ),
                  SizedBox(height: 16.h),
                  const ContactInfoCard(
                    title: "GITHUB",
                    value: "roman-dewan",
                    url: "https://github.com/roman-dewan",
                    isMobile: true,
                  ),
                  SizedBox(height: 16.h),
                  const ContactInfoCard(
                    title: "LINKEDIN",
                    value: "roman-dewan",
                    url:
                        "https://www.linkedin.com/in/md-roman-dewan-462a042b6/",
                    isMobile: true,
                  ),
                  SizedBox(height: 16.h),
                  const ContactInfoCard(
                    title: "RESUME",
                    value: "Download PDF",
                    url:
                        "https://drive.google.com/file/d/1EDraX7FNrGdBeQcYDrwy1Ab6M6k_r0jq/view?usp=sharing",
                    isMobile: true,
                  ),
                ],
              )
            : Wrap(
                spacing: 16.w,
                runSpacing: 16.h,
                children: const [
                  ContactInfoCard(
                    title: "EMAIL",
                    value: "roman.dewan18@gmail.com",
                    url:
                        "https://mail.google.com/mail/?view=cm&fs=1&to=roman.dewan18@gmail.com",
                  ),
                  ContactInfoCard(
                    title: "GITHUB",
                    value: "roman-dewan",
                    url: "https://github.com/roman-dewan",
                  ),
                  ContactInfoCard(
                    title: "LINKEDIN",
                    value: "roman-dewan",
                    url:
                        "https://www.linkedin.com/in/md-roman-dewan-462a042b6/",
                  ),
                  ContactInfoCard(
                    title: "RESUME",
                    value: "Download PDF",
                    url:
                        "https://drive.google.com/file/d/1EDraX7FNrGdBeQcYDrwy1Ab6M6k_r0jq/view?usp=sharing",
                  ),
                ],
              ),
      ],
    );
  }

  Widget _buildSayHelloButton() {
    bool isHovered = false;
    return StatefulBuilder(
      builder: (context, setState) {
        return MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => isHovered = true),
          onExit: (_) => setState(() => isHovered = false),
          child: GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => const ContactModal(),
              );
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: const Color(0xFF00FFFF),
                borderRadius: BorderRadius.circular(30.r), // Match pill shape
                boxShadow: isHovered
                    ? [
                        BoxShadow(
                          color: const Color(0xFF00FFFF).withValues(alpha: 0.5),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Say hello",
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(Icons.arrow_forward, color: Colors.black, size: 20.sp),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
