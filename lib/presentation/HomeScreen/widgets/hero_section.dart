import 'package:material_ui/material_ui.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'app_mockup_display.dart';
import 'hero_text_content.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewMyWorkTap;

  const HeroSection({super.key, required this.onViewMyWorkTap});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      verticalPadding: ResponsiveLayout.value<double>(
        context,
        mobile: 28,
        tablet: 44,
        desktop: 56,
      ),
      child: ResponsiveLayout(
        mobile: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeroTextContent(onViewMyWorkTap: onViewMyWorkTap),
            const SizedBox(height: 36),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 420),
                child: const AppMockupDisplay(),
              ),
            ),
          ],
        ),
        tablet: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 6,
              child: HeroTextContent(onViewMyWorkTap: onViewMyWorkTap),
            ),
            const SizedBox(width: 28),
            Expanded(
              flex: 5,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 500),
                child: const AppMockupDisplay(),
              ),
            ),
          ],
        ),
        desktop: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 6,
              child: HeroTextContent(onViewMyWorkTap: onViewMyWorkTap),
            ),
            const SizedBox(width: 48),
            const Expanded(flex: 5, child: AppMockupDisplay()),
          ],
        ),
      ),
    );
  }
}
