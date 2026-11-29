import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:roman_portfolio/presentation/about/about_screen.dart';
import 'package:roman_portfolio/presentation/project/project_screen.dart';
import 'package:roman_portfolio/presentation/skills/skills_screen.dart';
import 'package:roman_portfolio/presentation/contact/contact_screen.dart';
import 'widgets/custom_app_bar.dart';
import 'widgets/hero_section.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ScrollController _scrollController;
  bool _isScrolled = false;
  String _activeSection = 'Home';

  final Map<String, GlobalKey> _sectionKeys = {
    'Home': GlobalKey(),
    'About': GlobalKey(),
    'Skills': GlobalKey(),
    'Projects': GlobalKey(),
    'Contact': GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    if (_scrollController.offset > 50 && !_isScrolled) {
      setState(() {
        _isScrolled = true;
      });
    } else if (_scrollController.offset <= 50 && _isScrolled) {
      setState(() {
        _isScrolled = false;
      });
    }

    // Determine which section is currently visible
    String? visibleSection;
    for (var entry in _sectionKeys.entries) {
      final key = entry.value;
      if (key.currentContext != null) {
        final RenderObject? renderObject = key.currentContext!
            .findRenderObject();
        if (renderObject is RenderBox && renderObject.hasSize) {
          final position = renderObject.localToGlobal(Offset.zero).dy;
          // The section is considered active if its top edge is above the middle of the screen
          if (position <= MediaQuery.of(context).size.height * 0.4) {
            visibleSection = entry.key;
          }
        }
      }
    }

    if (visibleSection != null && visibleSection != _activeSection) {
      setState(() {
        _activeSection = visibleSection!;
      });
    }
  }

  void _scrollToSection(String section) {
    final key = _sectionKeys[section];
    if (key?.currentContext != null) {
      final context = key!.currentContext!;
      final RenderObject? renderObject = context.findRenderObject();
      if (renderObject is RenderBox && renderObject.hasSize) {
        final ScrollableState? scrollable = Scrollable.maybeOf(context);
        if (scrollable != null && _scrollController.hasClients) {
          final RenderBox scrollableBox =
              scrollable.context.findRenderObject() as RenderBox;
          final Offset offset = renderObject.localToGlobal(
            Offset.zero,
            ancestor: scrollableBox,
          );

          // Calculate the target scroll position, subtracting the app bar height (100)
          // so the section header isn't hidden underneath the floating app bar.
          final double targetScrollOffset =
              _scrollController.offset + offset.dy - 100.h;

          _scrollController.animateTo(
            targetScrollOffset.clamp(
              0.0,
              _scrollController.position.maxScrollExtent,
            ),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050B14),
      body: Stack(
        children: [
          // Grid Background
          Positioned.fill(
            child: ShaderMask(
              shaderCallback: (Rect bounds) {
                return RadialGradient(
                  center: const Alignment(0.0, -0.3),
                  radius: 0.7,
                  colors: [Colors.white, Colors.white.withValues(alpha: 0.0)],
                  stops: const [0.2, 1.0],
                ).createShader(bounds);
              },
              blendMode: BlendMode.dstIn,
              child: CustomPaint(painter: GridPainter()),
            ),
          ),

          // Top Center Glow
          Positioned(
            top: -150.h,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 600.w,
                height: 400.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF00FFFF).withValues(alpha: 0.15),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // Main Content
          Positioned.fill(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  SizedBox(
                    height: ResponsiveLayout.isMobile(context) ? 40.h : 100.h,
                  ), // Offset for floating app bar
                  SizedBox(
                    key: _sectionKeys['Home'],
                    child: HeroSection(
                      onViewMyWorkTap: () => _scrollToSection('Projects'),
                    ),
                  ),
                  SizedBox(
                    key: _sectionKeys['About'],
                    child: const AboutScreen(),
                  ),
                  SizedBox(
                    key: _sectionKeys['Skills'],
                    child: const SkillsScreen(),
                  ),
                  SizedBox(
                    key: _sectionKeys['Projects'],
                    child: const ProjectScreen(),
                  ),
                  SizedBox(
                    key: _sectionKeys['Contact'],
                    child: const ContactScreen(),
                  ),
                ],
              ),
            ),
          ),

          // Custom AppBar pinned at top
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: CustomAppBar(
              isScrolled: _isScrolled,
              activeSection: _activeSection,
              onNavTap: _scrollToSection,
            ),
          ),
        ],
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
          .withValues(alpha: 0.04) // Very subtle grid line color
      ..strokeWidth = 1.0;

    double spacing = 80.w;

    // Draw vertical lines
    for (double i = 0; i < size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }

    // Draw horizontal lines
    for (double i = 0; i < size.height; i += spacing) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
