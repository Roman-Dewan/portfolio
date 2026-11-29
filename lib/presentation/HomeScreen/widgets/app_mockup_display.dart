import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class AppMockupDisplay extends StatefulWidget {
  const AppMockupDisplay({super.key});

  @override
  State<AppMockupDisplay> createState() => _AppMockupDisplayState();
}

class _AppMockupDisplayState extends State<AppMockupDisplay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox(
          width: 410,
          height: 590,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Floating Phone Mockup
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(
                      0,
                      math.sin(_controller.value * 2 * math.pi) * 12,
                    ),
                    child: child,
                  );
                },
                child: Container(
                  width: 280,
                  height: 560,
                  decoration: BoxDecoration(
                    color: const Color(0xFF091321),
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(
                      color: const Color(0xFF00FFFF).withValues(alpha: 0.22),
                      width: 2.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00FFFF).withValues(alpha: 0.08),
                        blurRadius: 40,
                        spreadRadius: 2,
                      ),
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.55),
                        blurRadius: 30,
                        offset: const Offset(0, 20),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(36),
                    child: Column(
                      children: [
                        // Status Bar area
                        Padding(
                          padding: const EdgeInsets.fromLTRB(22, 16, 22, 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
                                style: GoogleFonts.poppins(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Container(
                                width: 76,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              const Icon(Icons.battery_full, size: 15),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Production Suite',
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey.shade400,
                                            fontSize: 11,
                                          ),
                                        ),
                                        Text(
                                          'Eon Systems',
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 17,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFF00FFFF,
                                        ).withValues(alpha: 0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.bolt_rounded,
                                        size: 18,
                                        color: Color(0xFF00FFFF),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                // Featured Highlight Card
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(18),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF003344),
                                        Color(0xFF001122),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: const Color(
                                        0xFF00FFFF,
                                      ).withValues(alpha: 0.3),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'FEATURED APP',
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xFF00FFFF),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'PulseNet Donor',
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 17,
                                        ),
                                      ),
                                      Text(
                                        'Real-time GPS & FCM sync',
                                        style: GoogleFonts.poppins(
                                          color: Colors.grey.shade300,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF00FFFF),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          'BLoC · MAPS · FCM',
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 9.5,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _buildGridItem(
                                            Icons.storefront_rounded,
                                            const Color(0xFF00FFFF),
                                            '20+ POS',
                                            const Color(0xFF002B36),
                                          ),
                                          _buildGridItem(
                                            Icons.route_rounded,
                                            Colors.purpleAccent,
                                            '350+ Agents',
                                            const Color(0xFF1F1638),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _buildGridItem(
                                            Icons.print_rounded,
                                            Colors.orangeAccent,
                                            'posprint_kit',
                                            const Color(0xFF2E1E14),
                                          ),
                                          _buildGridItem(
                                            Icons.cloud_done_rounded,
                                            const Color(0xFF00FF88),
                                            'netly API',
                                            const Color(0xFF0E2B24),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    const Icon(
                                      Icons.home_rounded,
                                      color: Color(0xFF00FFFF),
                                      size: 22,
                                    ),
                                    Icon(
                                      Icons.layers_rounded,
                                      color: Colors.grey.shade600,
                                      size: 22,
                                    ),
                                    Icon(
                                      Icons.code_rounded,
                                      color: Colors.grey.shade600,
                                      size: 22,
                                    ),
                                    Icon(
                                      Icons.person_outline_rounded,
                                      color: Colors.grey.shade600,
                                      size: 22,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Floating Interactive Badges
              Positioned(
                top: 90,
                right: 0,
                child: _buildAnimatedBadge(
                  'Flutter 3.x',
                  'Production UI',
                  const Color(0xFF00FFFF),
                  0.4,
                ),
              ),
              Positioned(
                bottom: 148,
                right: 0,
                child: _buildAnimatedBadge(
                  'BLoC + Clean',
                  'Offline-First',
                  const Color(0xFF00FFFF),
                  1.5,
                ),
              ),
              Positioned(
                top: 230,
                left: 0,
                child: _buildAnimatedBadge(
                  'bKash & NFC',
                  'Secure Checkout',
                  Colors.purpleAccent,
                  2.5,
                ),
              ),
              Positioned(
                bottom: 112,
                left: 4,
                child: _buildAnimatedBadge(
                  '2 Packages',
                  'pub.dev Author',
                  const Color(0xFF00FF88),
                  3.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedBadge(
    String title,
    String subtitle,
    Color accentColor,
    double phase,
  ) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            0,
            math.sin(_controller.value * 2 * math.pi + phase) * 8,
          ),
          child: child,
        );
      },
      child: _HoverFloatingBadge(
        title: title,
        subtitle: subtitle,
        accentColor: accentColor,
      ),
    );
  }

  Widget _buildGridItem(
    IconData icon,
    Color iconColor,
    String label,
    Color bgColor,
  ) {
    return Container(
      width: 114,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(height: 6),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _HoverFloatingBadge extends StatefulWidget {
  final String title;
  final String subtitle;
  final Color accentColor;

  const _HoverFloatingBadge({
    required this.title,
    required this.subtitle,
    required this.accentColor,
  });

  @override
  State<_HoverFloatingBadge> createState() => _HoverFloatingBadgeState();
}

class _HoverFloatingBadgeState extends State<_HoverFloatingBadge> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      opaque: true,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF0A0E1A),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _isHovered
                ? widget.accentColor
                : widget.accentColor.withValues(alpha: 0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: _isHovered
                  ? widget.accentColor.withValues(alpha: 0.28)
                  : Colors.black.withValues(alpha: 0.35),
              blurRadius: _isHovered ? 16 : 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: GoogleFonts.poppins(
                color: widget.accentColor,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            Text(
              widget.subtitle,
              style: GoogleFonts.poppins(
                color: Colors.grey.shade400,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
