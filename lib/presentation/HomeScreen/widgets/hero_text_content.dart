import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/contact_modal.dart';

import 'package:url_launcher/url_launcher.dart';

class HeroTextContent extends StatelessWidget {
  final VoidCallback onViewMyWorkTap;

  const HeroTextContent({super.key, required this.onViewMyWorkTap});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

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
            fontSize: isMobile ? 40.sp : 64.sp,
            fontWeight: FontWeight.w800,
            height: 1.1,
            letterSpacing: -1.5,
          ),
        ),
        RichText(
          text: TextSpan(
            style: GoogleFonts.poppins(
              fontSize: isMobile ? 40.sp : 64.sp,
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
          width: isMobile ? double.infinity : 500.w,
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(
                fontSize: isMobile ? 14.sp : 16.sp,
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
            _PrimaryButton(
              text: 'View My Work',
              onTap: onViewMyWorkTap,
              isMobile: isMobile,
            ),
            SizedBox(width: isMobile ? 12.w : 24.w),
            _SecondaryButton(
              text: 'Get In Touch',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => const ContactModal(),
                );
              },
              isMobile: isMobile,
            ),
          ],
        ),
        SizedBox(height: isMobile ? 32.h : 64.h),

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
            _HoverSocialLink(
              title: 'GitHub',
              url: 'https://github.com/roman-dewan',
            ),
            SizedBox(width: 16.w),
            _HoverSocialLink(
              title: 'LinkedIn',
              url: 'https://www.linkedin.com/in/md-roman-dewan-462a042b6/',
            ),
          ],
        ),
      ],
    );
  }
}

class _HoverSocialLink extends StatefulWidget {
  final String title;
  final String url;

  const _HoverSocialLink({required this.title, required this.url});

  @override
  State<_HoverSocialLink> createState() => _HoverSocialLinkState();
}

class _HoverSocialLinkState extends State<_HoverSocialLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () async {
          final uri = Uri.parse(widget.url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          }
        },
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            color: _isHovered ? const Color(0xFF00FFFF) : Colors.white,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline,
            decorationColor: _isHovered ? const Color(0xFF00FFFF) : Colors.grey,
          ),
          child: Text(widget.title),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final bool isMobile;

  const _PrimaryButton({
    required this.text,
    required this.onTap,
    this.isMobile = false,
  });

  @override
  State<_PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<_PrimaryButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(
            horizontal: widget.isMobile ? 16.w : 32.w,
            vertical: widget.isMobile ? 12.h : 16.h,
          ),
          decoration: BoxDecoration(
            color: _isHovered ? Colors.white : const Color(0xFF00FFFF),
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: [
              BoxShadow(
                color: const Color(
                  0xFF00FFFF,
                ).withValues(alpha: _isHovered ? 0.6 : 0.3),
                blurRadius: _isHovered ? 30 : 20,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Text(
                widget.text,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: widget.isMobile ? 12.sp : 16.sp,
                ),
              ),
              SizedBox(width: widget.isMobile ? 4.w : 8.w),
              Icon(
                Icons.arrow_forward,
                color: Colors.black,
                size: widget.isMobile ? 16.sp : 20.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final bool isMobile;

  const _SecondaryButton({
    required this.text,
    required this.onTap,
    this.isMobile = false,
  });

  @override
  State<_SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<_SecondaryButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(
            horizontal: widget.isMobile ? 16.w : 32.w,
            vertical: widget.isMobile ? 12.h : 16.h,
          ),
          decoration: BoxDecoration(
            color: _isHovered
                ? const Color(0xFF00FFFF).withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: _isHovered
                  ? const Color(0xFF00FFFF)
                  : Colors.grey.shade800,
            ),
          ),
          child: Row(
            children: [
              Text(
                widget.text,
                style: TextStyle(
                  color: _isHovered ? const Color(0xFF00FFFF) : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: widget.isMobile ? 12.sp : 16.sp,
                ),
              ),
              SizedBox(width: widget.isMobile ? 4.w : 8.w),
              Icon(
                Icons.arrow_outward,
                color: _isHovered ? const Color(0xFF00FFFF) : Colors.white,
                size: widget.isMobile ? 16.sp : 20.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
