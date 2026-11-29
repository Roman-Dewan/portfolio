import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';

class ContactModal extends StatelessWidget {
  const ContactModal({super.key});

  Widget _buildEmailBox(BuildContext context) {
    final bool isMobile = ResponsiveLayout.isMobile(context);

    final emailInfo = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "EMAIL",
          style: GoogleFonts.poppins(
            color: Colors.grey.shade500,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
          ),
        ),
        SizedBox(height: 4.h),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            "roman.dewan18@gmail.com",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: isMobile ? 14.sp : 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );

    final actionButtons = isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _CopyButton(email: "roman.dewan18@gmail.com"),
              SizedBox(height: 8.h),
              _buildSendEmailBtn(),
            ],
          )
        : Row(
            children: [
              const _CopyButton(email: "roman.dewan18@gmail.com"),
              SizedBox(width: 12.w),
              _buildSendEmailBtn(),
            ],
          );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16.w : 20.w,
        vertical: 16.h,
      ),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: Colors.grey.shade800),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                emailInfo,
                SizedBox(height: 16.h),
                actionButtons,
              ],
            )
          : Row(
              children: [
                Expanded(child: emailInfo),
                actionButtons,
              ],
            ),
    );
  }

  Widget _buildSendEmailBtn() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () async {
          final Uri emailLaunchUri = Uri.parse(
            'https://mail.google.com/mail/?view=cm&fs=1&to=roman.dewan18@gmail.com',
          );
          if (await canLaunchUrl(emailLaunchUri)) {
            await launchUrl(emailLaunchUri);
          }
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: const Color(0xFF00FFFF),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Send Email",
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 4.w),
              Icon(Icons.arrow_forward, color: Colors.black, size: 16.sp),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Dialog(
      backgroundColor: const Color(0xFF0F1722),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.r),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 600.w),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 24.w : 32.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top drag handle / indicator
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              // Available for work tag & Close button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8.w,
                        height: 8.w,
                        decoration: const BoxDecoration(
                          color: Color(0xFF00FF88),
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        "AVAILABLE FOR WORK",
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF00FF88),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(
                          Icons.close,
                          color: Colors.grey.shade400,
                          size: 20.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: isMobile ? 12.h : 24.h),

              // Title
              RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 24.sp : 42.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.1,
                    letterSpacing: -1,
                  ),
                  children: const [
                    TextSpan(text: "Let's build something\n"),
                    TextSpan(
                      text: "together.",
                      style: TextStyle(color: Color(0xFF00FFFF)),
                    ),
                  ],
                ),
              ),
              SizedBox(height: isMobile ? 16.h : 32.h),

              // Email box
              _buildEmailBox(context),
              SizedBox(height: isMobile ? 16.h : 32.h),

              // Also find me on section
              Text(
                "ALSO FIND ME ON",
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade500,
                  fontSize: isMobile ? 10.sp : 12.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
              SizedBox(height: isMobile ? 8.h : 16.h),

              _SocialCard(
                title: "GitHub",
                subtitle: "See my open-source work",
                iconWidget: FaIcon(
                  FontAwesomeIcons.github,
                  color: Colors.white,
                  size: isMobile ? 18.sp : 24.sp,
                ),
                url: "https://github.com/roman-dewan",
                isMobile: isMobile,
              ),
              SizedBox(height: isMobile ? 8.h : 12.h),
              _SocialCard(
                title: "LinkedIn",
                subtitle: "Connect professionally",
                iconWidget: FaIcon(
                  FontAwesomeIcons.linkedin,
                  color: const Color(0xFF0077b5),
                  size: isMobile ? 18.sp : 24.sp,
                ),
                url: "https://www.linkedin.com/in/md-roman-dewan-462a042b6/",
                isMobile: isMobile,
              ),
              SizedBox(height: isMobile ? 8.h : 12.h),
              _SocialCard(
                title: "Download Resume",
                subtitle: "PDF · Updated 2025",
                iconWidget: Icon(
                  Icons.download_outlined,
                  color: const Color(0xFF00FF88),
                  size: isMobile ? 18.sp : 24.sp,
                ),
                url:
                    "https://drive.google.com/file/d/1EDraX7FNrGdBeQcYDrwy1Ab6M6k_r0jq/view?usp=sharing",
                isMobile: isMobile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CopyButton extends StatefulWidget {
  final String email;

  const _CopyButton({required this.email});

  @override
  State<_CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<_CopyButton> {
  bool _isHovered = false;
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () async {
          await Clipboard.setData(ClipboardData(text: widget.email));
          setState(() => _copied = true);
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              setState(() => _copied = false);
            }
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: _isHovered
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: _isHovered
                  ? Colors.white.withValues(alpha: 0.2)
                  : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _copied ? Icons.check : Icons.copy,
                color: Colors.white,
                size: 16.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                _copied ? "Copied" : "Copy",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final Widget iconWidget;
  final String url;
  final bool isMobile;

  const _SocialCard({
    required this.title,
    required this.subtitle,
    required this.iconWidget,
    required this.url,
    this.isMobile = false,
  });

  @override
  State<_SocialCard> createState() => _SocialCardState();
}

class _SocialCardState extends State<_SocialCard> {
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
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: widget.isMobile ? 10.h : 16.h,
          ),
          decoration: BoxDecoration(
            color: _isHovered
                ? Colors.white.withValues(alpha: 0.05)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: _isHovered
                  ? Colors.white.withValues(alpha: 0.1)
                  : Colors.white.withValues(alpha: 0.05),
            ),
          ),
          child: Row(
            children: [
              widget.iconWidget,
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: widget.isMobile ? 12.sp : 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      widget.subtitle,
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade500,
                        fontSize: widget.isMobile ? 10.sp : 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.open_in_new,
                color: Colors.grey.shade600,
                size: widget.isMobile ? 14.sp : 18.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
