import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/responsive/responsive_layout.dart';
import 'widgets/custom_app_bar.dart';
import 'widgets/hero_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: Scaffold(
        backgroundColor: const Color(0xFF050B14),
        body: Center(
          child: Text(
            'Mobile Version Coming Soon',
            style: TextStyle(fontSize: 16.sp),
          ),
        ),
      ),
      desktop: Scaffold(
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
            Column(
              children: [
                const CustomAppBar(),
                const Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        HeroSection(),

                        /// about

                        /// skills

                        /// projects

                        /// contact
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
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
