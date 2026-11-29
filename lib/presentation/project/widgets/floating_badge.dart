import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class FloatingBadge extends StatefulWidget {
  final String text;
  final int delayMs;

  const FloatingBadge({super.key, required this.text, required this.delayMs});

  @override
  State<FloatingBadge> createState() => _FloatingBadgeState();
}

class _FloatingBadgeState extends State<FloatingBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final double phase = (widget.delayMs / 1000.0) * math.pi;
          final double offsetY =
              math.sin((_controller.value * 2 * math.pi) - phase) * 6.0;

          return Transform.translate(
            offset: Offset(0, offsetY),
            child: child,
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: _isHovered
                ? const Color(0xFF00FFFF).withValues(alpha: 0.12)
                : const Color(0xFF0A0F18),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _isHovered
                  ? const Color(0xFF00FFFF)
                  : Colors.white.withValues(alpha: 0.12),
            ),
          ),
          child: Text(
            widget.text,
            style: GoogleFonts.poppins(
              color: _isHovered ? const Color(0xFF00FFFF) : Colors.grey.shade300,
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
