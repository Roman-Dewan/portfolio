import 'package:material_ui/material_ui.dart';
import 'dart:math' as math;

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
      child: SizedBox(
        width: 400,
        height: 600,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // The Phone Mockup
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(
                    0,
                    math.sin(_controller.value * 2 * math.pi) * 15,
                  ),
                  child: child,
                );
              },
              child: Container(
                width: 280,
                height: 580,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 9, 19, 33),
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: Colors.grey.shade800, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: 30,
                      offset: const Offset(0, 20),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: Column(
                    children: [
                      // Status Bar area
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}",
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Container(
                              width: 80,
                              height: 20,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            const Icon(Icons.battery_full, size: 16),
                          ],
                        ),
                      ),
                      // App Content Fake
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
                                        'Good morning,',
                                        style: TextStyle(
                                          color: Colors.grey.shade400,
                                          fontSize: 12,
                                        ),
                                      ),
                                      const Text(
                                        'Roman 👋',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade900,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.notifications_none,
                                      size: 20,
                                      color: Colors.orange,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Expanded(
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Featured Card
                                      Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(20),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFF003344),
                                              Color(0xFF001122),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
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
                                            const Text(
                                              'FEATURED',
                                              style: TextStyle(
                                                color: Color(0xFF00FFFF),
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 1,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            const Text(
                                              'Summer Collection',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),
                                            const Text(
                                              'Up to 60% off today',
                                              style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 12,
                                              ),
                                            ),
                                            const SizedBox(height: 16),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 16,
                                                    vertical: 8,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF00FFFF),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: const Text(
                                                'SHOP NOW',
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 10,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      // Grid Menu Fake
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _buildGridItem(
                                            Icons.local_fire_department,
                                            Colors.orange,
                                            'Trending',
                                            const Color(0xFF003344),
                                          ),
                                          _buildGridItem(
                                            Icons.new_releases,
                                            Colors.purple,
                                            'New',
                                            const Color(0xFF202D76),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 16),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _buildGridItem(
                                            Icons.star,
                                            Colors.yellow,
                                            'Popular',
                                            const Color.fromARGB(
                                              255,
                                              52,
                                              32,
                                              25,
                                            ),
                                          ),
                                          _buildGridItem(
                                            Icons.flash_on,
                                            Colors.cyan,
                                            'Flash',
                                            const Color(0xFF003344),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              // Bottom Bar fake
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  const Icon(
                                    Icons.home,
                                    color: Color(0xFF00FFFF),
                                    size: 24,
                                  ),
                                  Icon(
                                    Icons.search,
                                    color: Colors.grey.shade600,
                                    size: 24,
                                  ),
                                  Icon(
                                    Icons.favorite_border,
                                    color: Colors.grey.shade600,
                                    size: 24,
                                  ),
                                  Icon(
                                    Icons.person_outline,
                                    color: Colors.grey.shade600,
                                    size: 24,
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

            // Floating Badges
            // Flutter 3.x
            Positioned(
              top: 100,
              right: 00,
              child: _buildAnimatedBadge(
                'Flutter 3.x',
                'cross-platform',
                const Color(0xFF00FFFF),
                0.5,
              ),
            ),
            // Clean Arch
            Positioned(
              bottom: 150,
              right: 0,
              child: _buildAnimatedBadge(
                'Clean Arch',
                'architecture',
                const Color(0xFF00FFFF),
                1.5,
              ),
            ),
            // Firebase
            Positioned(
              top: 250,
              left: 10,
              child: _buildAnimatedBadge(
                'Firebase',
                'backend',
                Colors.purpleAccent,
                2.5,
              ),
            ),
            // 5+ Projects
            Positioned(
              bottom: 120,
              left: 0,
              child: _buildAnimatedBadge(
                '5+ Projects',
                'shipped',
                Colors.greenAccent,
                3.5,
              ),
            ),
          ],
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
            math.sin(_controller.value * 2 * math.pi + phase) * 10,
          ),
          child: child,
        );
      },
      child: _buildBadge(title, subtitle, accentColor),
    );
  }

  Widget _buildGridItem(
    IconData icon,
    Color iconColor,
    String label,
    Color bgColor,
  ) {
    return Container(
      width: 110,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildBadge(String title, String subtitle, Color accentColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0E1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade800),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: accentColor,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(color: Colors.grey.shade500, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
