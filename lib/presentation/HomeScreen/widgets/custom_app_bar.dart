import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/blinking_dot.dart';
import 'package:roman_portfolio/widgets/contact_modal.dart';

/// Top navigation bar that shows pill navigation on wide viewports
/// and collapses cleanly into a compact bar + drawer trigger on mobile/tablet.
class CustomAppBar extends StatelessWidget {
  static const List<String> navItems = [
    'Home',
    'About',
    'Experience',
    'Skills',
    'Projects',
    'Contact',
  ];

  final bool isScrolled;
  final String activeSection;
  final ValueChanged<String>? onNavTap;
  final VoidCallback? onMenuTap;

  const CustomAppBar({
    super.key,
    this.isScrolled = false,
    this.activeSection = 'Home',
    this.onNavTap,
    this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool compact = ResponsiveLayout.isCompactNav(context);
    final double horizontalPad = ResponsiveLayout.horizontalPaddingForWidth(
      MediaQuery.sizeOf(context).width,
    );

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: isScrolled ? 14 : 0,
          sigmaY: isScrolled ? 14 : 0,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPad,
            vertical: compact ? 12 : 16,
          ),
          decoration: BoxDecoration(
            color: isScrolled
                ? const Color(0xFF050B14).withValues(alpha: 0.84)
                : Colors.transparent,
            border: Border(
              bottom: BorderSide(
                color: isScrolled
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.transparent,
              ),
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: ResponsiveLayout.maxContentWidth,
              ),
              child: compact
                  ? _buildCompactBar(context)
                  : _buildDesktopBar(context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCompactBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _LogoButton(onTap: () => onNavTap?.call('Home'), fontSize: 17),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _HireMeButton(
              compact: true,
              onTap: () => _openContactModal(context),
            ),
            const SizedBox(width: 10),
            _MenuTriggerButton(onTap: onMenuTap),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _LogoButton(onTap: () => onNavTap?.call('Home'), fontSize: 20),
        const SizedBox(width: 16),
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: navItems
                    .map(
                      (item) => _NavLinkItem(
                        title: item,
                        isActive: activeSection == item,
                        onTap: () => onNavTap?.call(item),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        _HireMeButton(compact: false, onTap: () => _openContactModal(context)),
      ],
    );
  }

  void _openContactModal(BuildContext context) {
    showDialog(context: context, builder: (context) => const ContactModal());
  }
}

class _LogoButton extends StatefulWidget {
  final VoidCallback onTap;
  final double fontSize;

  const _LogoButton({required this.onTap, required this.fontSize});

  @override
  State<_LogoButton> createState() => _LogoButtonState();
}

class _LogoButtonState extends State<_LogoButton> {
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
        child: AnimatedScale(
          duration: const Duration(milliseconds: 180),
          scale: _isHovered ? 1.05 : 1.0,
          child: Text(
            '< RD />',
            style: GoogleFonts.poppins(
              color: _isHovered ? Colors.white : const Color(0xFF00FFFF),
              fontSize: widget.fontSize,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              shadows: _isHovered
                  ? [
                      Shadow(
                        color: const Color(0xFF00FFFF).withValues(alpha: 0.6),
                        blurRadius: 12,
                      ),
                    ]
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLinkItem extends StatefulWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _NavLinkItem({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavLinkItem> createState() => _NavLinkItemState();
}

class _NavLinkItemState extends State<_NavLinkItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool highlighted = widget.isActive || _isHovered;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: widget.isActive
                ? const Color(0xFF00FFFF).withValues(alpha: 0.14)
                : (_isHovered
                      ? Colors.white.withValues(alpha: 0.06)
                      : Colors.transparent),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: widget.isActive
                  ? const Color(0xFF00FFFF).withValues(alpha: 0.35)
                  : Colors.transparent,
            ),
          ),
          child: Text(
            widget.title,
            style: GoogleFonts.poppins(
              color: widget.isActive
                  ? const Color(0xFF00FFFF)
                  : (highlighted ? Colors.white : Colors.grey.shade400),
              fontWeight: widget.isActive ? FontWeight.w600 : FontWeight.w500,
              fontSize: 13.5,
            ),
          ),
        ),
      ),
    );
  }
}

class _HireMeButton extends StatefulWidget {
  final bool compact;
  final VoidCallback onTap;

  const _HireMeButton({required this.compact, required this.onTap});

  @override
  State<_HireMeButton> createState() => _HireMeButtonState();
}

class _HireMeButtonState extends State<_HireMeButton> {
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
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 12 : 18,
            vertical: widget.compact ? 7 : 10,
          ),
          decoration: BoxDecoration(
            color: _isHovered
                ? const Color(0xFF00FFFF).withValues(alpha: 0.18)
                : const Color(0xFF00FFFF).withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: _isHovered
                  ? const Color(0xFF00FFFF)
                  : const Color(0xFF00FFFF).withValues(alpha: 0.35),
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: const Color(0xFF00FFFF).withValues(alpha: 0.24),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : const [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const BlinkingDot(color: Color(0xFF00FF88), size: 7),
              const SizedBox(width: 8),
              Text(
                'Hire Me',
                style: GoogleFonts.poppins(
                  color: const Color(0xFF00FFFF),
                  fontWeight: FontWeight.w600,
                  fontSize: widget.compact ? 12.5 : 13.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuTriggerButton extends StatefulWidget {
  final VoidCallback? onTap;

  const _MenuTriggerButton({required this.onTap});

  @override
  State<_MenuTriggerButton> createState() => _MenuTriggerButtonState();
}

class _MenuTriggerButtonState extends State<_MenuTriggerButton> {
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
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _isHovered
                ? const Color(0xFF00FFFF).withValues(alpha: 0.12)
                : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _isHovered
                  ? const Color(0xFF00FFFF).withValues(alpha: 0.5)
                  : Colors.white.withValues(alpha: 0.12),
            ),
          ),
          child: const Icon(
            Icons.menu_rounded,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }
}
