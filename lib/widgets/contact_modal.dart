import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/core/utils/link_launcher.dart';
import 'package:roman_portfolio/widgets/blinking_dot.dart';

class ContactModal extends StatelessWidget {
  static const String email = 'roman.dewan18@gmail.com';
  static const String resumeUrl =
      'https://drive.google.com/drive/folders/1DKI22wkGIax23KDr8Pd-V0AIpM2Jz6u_?usp=sharing';

  const ContactModal({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveLayout.isMobile(context);

    return Dialog(
      backgroundColor: const Color(0xFF0F1722),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 20 : 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top indicator
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Status + Close button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const BlinkingDot(color: Color(0xFF00FF88), size: 8),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'AVAILABLE FOR COLLABORATION',
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF00FF88),
                              fontSize: isMobile ? 11 : 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  _HoverCloseButton(onTap: () => Navigator.of(context).pop()),
                ],
              ),
              const SizedBox(height: 18),

              // Title
              RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 26 : 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.12,
                    letterSpacing: -1,
                  ),
                  children: const [
                    TextSpan(text: "Let's build something\n"),
                    TextSpan(
                      text: 'together.',
                      style: TextStyle(color: Color(0xFF00FFFF)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              // Email Card
              _buildEmailBox(isMobile),
              const SizedBox(height: 22),

              Text(
                'ALSO FIND ME ON',
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade500,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 12),

              _SocialCard(
                title: 'GitHub',
                subtitle: 'github.com/Roman-Dewan',
                iconWidget: const FaIcon(
                  FontAwesomeIcons.github,
                  color: Colors.white,
                  size: 20,
                ),
                url: 'https://github.com/Roman-Dewan',
              ),
              const SizedBox(height: 10),
              _SocialCard(
                title: 'LinkedIn',
                subtitle: 'Connect professionally',
                iconWidget: const FaIcon(
                  FontAwesomeIcons.linkedin,
                  color: Color(0xFF0A66C2),
                  size: 20,
                ),
                url: 'https://www.linkedin.com/in/md-roman-dewan-462a042b6/',
              ),
              const SizedBox(height: 10),
              _SocialCard(
                title: 'Open-Source Packages (pub.dev)',
                subtitle: 'netly · posprint_kit',
                iconWidget: const Icon(
                  Icons.inventory_2_outlined,
                  color: Color(0xFF00FFFF),
                  size: 21,
                ),
                url: 'https://pub.dev/packages/netly',
              ),
              const SizedBox(height: 10),
              _SocialCard(
                title: 'View Resume',
                subtitle: 'Google Drive · Updated 2026',
                iconWidget: const Icon(
                  Icons.description_outlined,
                  color: Color(0xFF00FF88),
                  size: 21,
                ),
                url: resumeUrl,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmailBox(bool isMobile) {
    final emailInfo = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'EMAIL',
          style: GoogleFonts.poppins(
            color: Colors.grey.shade500,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            email,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: isMobile ? 14 : 15.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );

    final buttons = Wrap(
      spacing: 10,
      runSpacing: 8,
      children: const [
        _CopyButton(email: email),
        _SendEmailButton(),
      ],
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 14 : 18,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.02),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [emailInfo, const SizedBox(height: 14), buttons],
            )
          : Row(
              children: [
                Expanded(child: emailInfo),
                const SizedBox(width: 12),
                buttons,
              ],
            ),
    );
  }
}

class _HoverCloseButton extends StatefulWidget {
  final VoidCallback onTap;

  const _HoverCloseButton({required this.onTap});

  @override
  State<_HoverCloseButton> createState() => _HoverCloseButtonState();
}

class _HoverCloseButtonState extends State<_HoverCloseButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _isHovered
                ? Colors.white.withValues(alpha: 0.14)
                : Colors.white.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.close, color: Colors.white70, size: 18),
        ),
      ),
    );
  }
}

class _SendEmailButton extends StatefulWidget {
  const _SendEmailButton();

  @override
  State<_SendEmailButton> createState() => _SendEmailButtonState();
}

class _SendEmailButtonState extends State<_SendEmailButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => launchExternalUrl(
          'https://mail.google.com/mail/?view=cm&fs=1&to=${ContactModal.email}',
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
          decoration: BoxDecoration(
            color: _isHovered ? Colors.white : const Color(0xFF00FFFF),
            borderRadius: BorderRadius.circular(12),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: const Color(0xFF00FFFF).withValues(alpha: 0.35),
                      blurRadius: 16,
                    ),
                  ]
                : const [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Send Email',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 6),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                transform: Matrix4.translationValues(_isHovered ? 3 : 0, 0, 0),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.black,
                  size: 16,
                ),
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
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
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
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: _isHovered
                ? Colors.white.withValues(alpha: 0.12)
                : Colors.white.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isHovered
                  ? const Color(0xFF00FFFF).withValues(alpha: 0.5)
                  : Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _copied ? Icons.check_rounded : Icons.copy_rounded,
                color: _copied ? const Color(0xFF00FF88) : Colors.white,
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                _copied ? 'Copied' : 'Copy',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 13.5,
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

  const _SocialCard({
    required this.title,
    required this.subtitle,
    required this.iconWidget,
    required this.url,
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
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => launchExternalUrl(widget.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            color: _isHovered
                ? const Color(0xFF00FFFF).withValues(alpha: 0.07)
                : Colors.white.withValues(alpha: 0.02),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _isHovered
                  ? const Color(0xFF00FFFF).withValues(alpha: 0.4)
                  : Colors.white.withValues(alpha: 0.07),
            ),
          ),
          child: Row(
            children: [
              widget.iconWidget,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      widget.subtitle,
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade400,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.open_in_new_rounded,
                color: _isHovered
                    ? const Color(0xFF00FFFF)
                    : Colors.grey.shade500,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
