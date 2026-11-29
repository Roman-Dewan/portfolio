import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Interactive card container with smooth elevation, border glow, and background tint on hover.
class HoverSurfaceCard extends StatefulWidget {
  final Widget child;
  final Color accentColor;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color baseColor;
  final bool liftOnHover;

  const HoverSurfaceCard({
    super.key,
    required this.child,
    this.accentColor = const Color(0xFF00FFFF),
    this.onTap,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = 20,
    this.baseColor = const Color(0x06FFFFFF),
    this.liftOnHover = true,
  });

  @override
  State<HoverSurfaceCard> createState() => _HoverSurfaceCardState();
}

class _HoverSurfaceCardState extends State<HoverSurfaceCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool interactive = widget.onTap != null;
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      transform: Matrix4.translationValues(
        0,
        _isHovered && widget.liftOnHover ? -4 : 0,
        0,
      ),
      padding: widget.padding,
      decoration: BoxDecoration(
        color: _isHovered
            ? widget.accentColor.withValues(alpha: 0.06)
            : widget.baseColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: _isHovered
              ? widget.accentColor.withValues(alpha: 0.45)
              : Colors.white.withValues(alpha: 0.08),
          width: 1.1,
        ),
        boxShadow: _isHovered
            ? [
                BoxShadow(
                  color: widget.accentColor.withValues(alpha: 0.12),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ]
            : const [],
      ),
      child: widget.child,
    );

    return MouseRegion(
      cursor: interactive ? SystemMouseCursors.click : SystemMouseCursors.basic,
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: interactive
          ? GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onTap,
              child: card,
            )
          : card,
    );
  }
}

/// Primary or outlined CTA button with arrow slide and glow hover animations.
class HoverActionButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool primary;
  final Color accentColor;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final double fontSize;

  const HoverActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.primary = true,
    this.accentColor = const Color(0xFF00FFFF),
    this.padding,
    this.borderRadius = 10,
    this.fontSize = 15,
  });

  @override
  State<HoverActionButton> createState() => _HoverActionButtonState();
}

class _HoverActionButtonState extends State<HoverActionButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final effectivePadding =
        widget.padding ??
        const EdgeInsets.symmetric(horizontal: 24, vertical: 14);
    final Color foreground = widget.primary
        ? Colors.black
        : (_isHovered ? widget.accentColor : Colors.white);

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
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _isHovered ? -2 : 0, 0),
          padding: effectivePadding,
          decoration: BoxDecoration(
            color: widget.primary
                ? (_isHovered ? Colors.white : widget.accentColor)
                : (_isHovered
                      ? widget.accentColor.withValues(alpha: 0.12)
                      : Colors.white.withValues(alpha: 0.02)),
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: widget.primary
                ? null
                : Border.all(
                    color: _isHovered
                        ? widget.accentColor
                        : Colors.white.withValues(alpha: 0.16),
                  ),
            boxShadow: widget.primary || _isHovered
                ? [
                    BoxShadow(
                      color: widget.accentColor.withValues(
                        alpha: widget.primary
                            ? (_isHovered ? 0.5 : 0.25)
                            : 0.2,
                      ),
                      blurRadius: _isHovered ? 24 : 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : const [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  widget.label,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    color: foreground,
                    fontWeight: FontWeight.w700,
                    fontSize: widget.fontSize,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                transform: Matrix4.translationValues(_isHovered ? 4 : 0, 0, 0),
                child: Icon(
                  widget.icon,
                  color: foreground,
                  size: widget.fontSize + 3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Interactive skill or technology tag pill with smooth hover highlight.
class HoverChip extends StatefulWidget {
  final String label;
  final Color accentColor;
  final VoidCallback? onTap;
  final double fontSize;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  const HoverChip({
    super.key,
    required this.label,
    this.accentColor = const Color(0xFF00FFFF),
    this.onTap,
    this.fontSize = 12,
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
    this.borderRadius = 8,
  });

  @override
  State<HoverChip> createState() => _HoverChipState();
}

class _HoverChipState extends State<HoverChip> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final content = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      transform: Matrix4.translationValues(0, _isHovered ? -2 : 0, 0),
      padding: widget.padding,
      decoration: BoxDecoration(
        color: _isHovered
            ? widget.accentColor.withValues(alpha: 0.14)
            : widget.accentColor.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: _isHovered
              ? widget.accentColor.withValues(alpha: 0.85)
              : widget.accentColor.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        widget.label,
        style: GoogleFonts.poppins(
          color: _isHovered ? widget.accentColor : Colors.white,
          fontSize: widget.fontSize,
          fontWeight: FontWeight.w500,
        ),
      ),
    );

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: widget.onTap != null
          ? GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onTap,
              child: content,
            )
          : content,
    );
  }
}
