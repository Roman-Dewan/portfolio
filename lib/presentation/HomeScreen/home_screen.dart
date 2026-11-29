import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/core/utils/link_launcher.dart';
import 'package:roman_portfolio/presentation/about/about_screen.dart';
import 'package:roman_portfolio/presentation/contact/contact_screen.dart';
import 'package:roman_portfolio/presentation/experience/experience_screen.dart';
import 'package:roman_portfolio/presentation/project/project_screen.dart';
import 'package:roman_portfolio/presentation/skills/skills_screen.dart';
import 'package:roman_portfolio/widgets/contact_modal.dart';
import 'widgets/custom_app_bar.dart';
import 'widgets/hero_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final ScrollController _scrollController;
  bool _isScrolled = false;
  bool _showScrollTop = false;
  String _activeSection = 'Home';

  final Map<String, GlobalKey> _sectionKeys = {
    'Home': GlobalKey(),
    'About': GlobalKey(),
    'Experience': GlobalKey(),
    'Skills': GlobalKey(),
    'Projects': GlobalKey(),
    'Contact': GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final double offset = _scrollController.offset;
    final bool scrolledNow = offset > 40;
    final bool showTopNow = offset > 450;

    if (scrolledNow != _isScrolled || showTopNow != _showScrollTop) {
      setState(() {
        _isScrolled = scrolledNow;
        _showScrollTop = showTopNow;
      });
    }

    String? visibleSection;
    final double threshold = MediaQuery.sizeOf(context).height * 0.38;
    for (final entry in _sectionKeys.entries) {
      final keyContext = entry.value.currentContext;
      if (keyContext != null) {
        final renderObject = keyContext.findRenderObject();
        if (renderObject is RenderBox && renderObject.hasSize) {
          final position = renderObject.localToGlobal(Offset.zero).dy;
          if (position <= threshold) {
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
    if (section == 'Home') {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 520),
          curve: Curves.easeInOutCubic,
        );
      }
      return;
    }

    final key = _sectionKeys[section];
    final targetContext = key?.currentContext;
    if (targetContext == null || !_scrollController.hasClients) return;

    final renderObject = targetContext.findRenderObject();
    final scrollable = Scrollable.maybeOf(targetContext);
    if (renderObject is RenderBox && renderObject.hasSize && scrollable != null) {
      final scrollableBox = scrollable.context.findRenderObject() as RenderBox;
      final offset = renderObject.localToGlobal(
        Offset.zero,
        ancestor: scrollableBox,
      );
      final double appBarOffset = ResponsiveLayout.isCompactNav(context) ? 68 : 80;
      final double targetScrollOffset =
          _scrollController.offset + offset.dy - appBarOffset;

      _scrollController.animateTo(
        targetScrollOffset.clamp(
          0.0,
          _scrollController.position.maxScrollExtent,
        ),
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isCompact = ResponsiveLayout.isCompactNav(context);
    final double topOffset = isCompact ? 68 : 84;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFF050B14),
      endDrawer: isCompact ? _buildMobileDrawer(context) : null,
      body: Stack(
        children: [
          // Subtle Grid Background
          Positioned.fill(
            child: ShaderMask(
              shaderCallback: (Rect bounds) {
                return RadialGradient(
                  center: const Alignment(0.0, -0.35),
                  radius: 0.78,
                  colors: [Colors.white, Colors.white.withValues(alpha: 0.0)],
                  stops: const [0.15, 1.0],
                ).createShader(bounds);
              },
              blendMode: BlendMode.dstIn,
              child: const CustomPaint(painter: GridPainter()),
            ),
          ),

          // Ambient Top Glow
          Positioned(
            top: -160,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Center(
                child: Container(
                  width: 680,
                  height: 420,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF00FFFF).withValues(alpha: 0.14),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 1.0],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Main Scrollable Portfolio Content
          Positioned.fill(
            child: Scrollbar(
              controller: _scrollController,
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    SizedBox(height: topOffset),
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
                      key: _sectionKeys['Experience'],
                      child: const ExperienceScreen(),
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
          ),

          // Sticky Glassmorphic AppBar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: CustomAppBar(
              isScrolled: _isScrolled,
              activeSection: _activeSection,
              onNavTap: _scrollToSection,
              onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
            ),
          ),

          // Floating Back-to-Top Button
          Positioned(
            right: 24,
            bottom: 24,
            child: AnimatedSlide(
              duration: const Duration(milliseconds: 220),
              offset: _showScrollTop ? Offset.zero : const Offset(0, 1.5),
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 220),
                opacity: _showScrollTop ? 1.0 : 0.0,
                child: IgnorePointer(
                  ignoring: !_showScrollTop,
                  child: _BackToTopButton(
                    onTap: () => _scrollToSection('Home'),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context) {
    return Drawer(
      width: 285,
      backgroundColor: const Color(0xFF09111D),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '< RD />',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF00FFFF),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: Colors.white70),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Divider(color: Colors.white.withValues(alpha: 0.08)),
              const SizedBox(height: 12),
              Expanded(
                child: ListView(
                  children: CustomAppBar.navItems.map((item) {
                    final bool isActive = _activeSection == item;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        tileColor: isActive
                            ? const Color(0xFF00FFFF).withValues(alpha: 0.1)
                            : Colors.transparent,
                        title: Text(
                          item,
                          style: GoogleFonts.poppins(
                            color: isActive
                                ? const Color(0xFF00FFFF)
                                : Colors.white,
                            fontWeight: isActive
                                ? FontWeight.w600
                                : FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 14,
                          color: isActive
                              ? const Color(0xFF00FFFF)
                              : Colors.white38,
                        ),
                        onTap: () {
                          Navigator.of(context).pop();
                          _scrollToSection(item);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              Divider(color: Colors.white.withValues(alpha: 0.08)),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00FFFF),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    showDialog(
                      context: context,
                      builder: (context) => const ContactModal(),
                    );
                  },
                  icon: const Icon(Icons.mail_outline_rounded, size: 18),
                  label: Text(
                    'Hire Me / Contact',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _DrawerQuickChip(
                    label: 'GitHub',
                    onTap: () => launchExternalUrl(
                      'https://github.com/Roman-Dewan',
                    ),
                  ),
                  _DrawerQuickChip(
                    label: 'LinkedIn',
                    onTap: () => launchExternalUrl(
                      'https://www.linkedin.com/in/md-roman-dewan-462a042b6/',
                    ),
                  ),
                  _DrawerQuickChip(
                    label: 'pub.dev',
                    onTap: () => launchExternalUrl(
                      'https://pub.dev/packages/netly',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerQuickChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _DrawerQuickChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white70,
        side: BorderSide(color: Colors.white.withValues(alpha: 0.14)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: onTap,
      child: Text(label, style: GoogleFonts.poppins(fontSize: 12)),
    );
  }
}

class _BackToTopButton extends StatefulWidget {
  final VoidCallback onTap;

  const _BackToTopButton({required this.onTap});

  @override
  State<_BackToTopButton> createState() => _BackToTopButtonState();
}

class _BackToTopButtonState extends State<_BackToTopButton> {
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
          width: 44,
          height: 44,
          transform: Matrix4.translationValues(0, _isHovered ? -3 : 0, 0),
          decoration: BoxDecoration(
            color: _isHovered
                ? const Color(0xFF00FFFF)
                : const Color(0xFF0F1928),
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFF00FFFF).withValues(
                alpha: _isHovered ? 1.0 : 0.45,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00FFFF).withValues(
                  alpha: _isHovered ? 0.35 : 0.15,
                ),
                blurRadius: 16,
              ),
            ],
          ),
          child: Icon(
            Icons.keyboard_arrow_up_rounded,
            color: _isHovered ? Colors.black : const Color(0xFF00FFFF),
            size: 24,
          ),
        ),
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  const GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.035)
      ..strokeWidth = 1.0;

    const double spacing = 72;

    for (double i = 0; i < size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }

    for (double i = 0; i < size.height; i += spacing) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
