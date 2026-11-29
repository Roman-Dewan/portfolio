import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roman_portfolio/core/responsive/responsive_layout.dart';
import 'package:roman_portfolio/widgets/section_tag_name.dart';
import 'widgets/featured_project_card.dart';
import 'widgets/floating_badge.dart';
import 'widgets/project_card.dart';
import 'widgets/project_shared.dart';

class ProjectScreen extends StatelessWidget {
  const ProjectScreen({super.key});

  static const PortfolioProject _featuredProject = PortfolioProject(
    title: 'PulseNet',
    subtitle: 'Blood Donation & Donor Management Platform',
    category: 'FEATURED APP',
    platformTag: 'Flutter · BLoC · Maps',
    description:
        'Location-aware donor discovery and emergency blood request platform built with Google Maps API, Firebase streams, real-time chat, and FCM push notifications.',
    highlights: [
      'Implemented location-based donor discovery and real-time donor tracking with Google Maps API and Firebase streams so seekers can identify nearby eligible donors.',
      'Integrated Firebase Cloud Messaging (FCM) notifications, real-time chat, and live request updates to streamline donor–requester coordination.',
      'Built donor-request matching workflows, blood availability controls, and donor profile management using BLoC state management.',
    ],
    tags: ['Flutter', 'Dart', 'BLoC', 'Firebase', 'FCM', 'Google Maps API'],
    accentColor: Color(0xFF00FFFF),
    icon: Icons.favorite_rounded,
  );

  static const List<PortfolioProject> _projects = [
    PortfolioProject(
      title: 'Kin & Kin Child',
      subtitle: 'Parental Control & Child Monitoring Platform',
      category: 'DUAL-APP SUITE',
      platformTag: 'Parent & Child Apps',
      description:
          'Dual-application ecosystem (separate Parent and Child Flutter apps) featuring device pairing, OpenStreetMap live location tracking, app restriction controls, and remote screen/camera viewing.',
      highlights: [
        'Architected a dual-application ecosystem (separate Parent and Child Flutter apps) with device-pairing and backend synchronization via Supabase and REST APIs.',
        'Implemented real-time location tracking and map visualization powered by OpenStreetMap for continuous guardian visibility.',
        'Built application usage monitoring, remote app restriction controls, live screen mirroring, and remote front/rear camera viewing features.',
      ],
      tags: ['Flutter', 'BLoC', 'Supabase', 'REST API', 'OpenStreetMap'],
      accentColor: Color(0xFFD500F9),
      icon: Icons.family_restroom_rounded,
    ),
    PortfolioProject(
      title: 'TrackFlow',
      subtitle: 'Field Force Automation & Workforce Tracking',
      category: 'ENTERPRISE',
      platformTag: 'Field Sales Suite',
      description:
          'Workforce automation platform combining attendance tracking, background GPS visibility, order & inventory reporting, and MFS payment deposit workflows with digital receipts.',
      highlights: [
        'Engineered a field-force management app combining attendance tracking, activity monitoring, and background location services for real-time shift visibility.',
        'Integrated REST APIs to handle order processing, stock management, inventory tracking, and operational business reporting.',
        'Implemented Mobile Financial Services (MFS) payment and deposit collection workflows paired with automated digital receipt generation.',
      ],
      tags: ['Flutter', 'BLoC', 'REST API', 'Background Location', 'MFS'],
      accentColor: Color(0xFF00FF88),
      icon: Icons.route_rounded,
    ),
    PortfolioProject(
      title: 'CraftyBay',
      subtitle: 'E-Commerce & Inventory Management App',
      category: 'COMMERCE',
      platformTag: 'Mobile Storefront',
      description:
          'Modular shopping application with catalog synchronization, category discovery, cart/checkout flows, stock tracking, and live order fulfillment views.',
      highlights: [
        'Built modular e-commerce product discovery, category browsing, cart management, and checkout workflows backed by BLoC state management.',
        'Integrated REST APIs for catalog synchronization, purchasing/payment workflows, stock tracking, and live inventory availability.',
        'Implemented customer-facing order tracking and order management views for transparent purchase fulfillment visibility.',
      ],
      tags: ['Flutter', 'Dart', 'BLoC', 'REST API'],
      accentColor: Color(0xFFFF9100),
      icon: Icons.shopping_bag_rounded,
    ),
    PortfolioProject(
      title: 'Learn Craft',
      subtitle: 'E-Learning & Course Management Platform',
      category: 'EDTECH',
      platformTag: 'Offline-Ready',
      description:
          'Online learning platform supporting course discovery, enrollment, instructor video lecture management, and offline-saved study materials.',
      highlights: [
        'Developed an online learning platform supporting course categorization, discovery, purchasing, and enrollment via REST APIs.',
        'Built instructor course management workflows for uploading and organizing video lectures alongside a dedicated student lecture interface.',
        'Integrated local content storage to support offline access to saved learning materials without internet connectivity.',
      ],
      tags: ['Flutter', 'Dart', 'BLoC', 'REST API', 'Local Storage'],
      accentColor: Color(0xFF40C4FF),
      icon: Icons.school_rounded,
    ),
  ];

  static const List<PortfolioProject> _packages = [
    PortfolioProject(
      title: 'netly',
      subtitle: 'Cross-Platform Flutter REST API Networking Package',
      category: 'PUB.DEV PACKAGE',
      platformTag: 'All Platforms',
      description:
          'Reusable REST API client with pre-flight connectivity checks (NoInternetError), automatic JSON request/response encoding and decoding, and structured ApiResponse error handling.',
      highlights: [
        'Published reusable REST API client supporting Android, iOS, Desktop, and Web.',
        'Built-in pre-flight connectivity validation (NoInternetError) before network calls.',
        'Automatic JSON serialization/deserialization and strongly typed ApiResponse error handling.',
      ],
      tags: ['Dart', 'Flutter', 'REST APIs', 'Android / iOS / Web / Desktop'],
      accentColor: Color(0xFF00FFFF),
      icon: Icons.public_rounded,
      externalUrl: 'https://pub.dev/packages/netly',
      externalLabel: 'pub.dev',
    ),
    PortfolioProject(
      title: 'posprint_kit',
      subtitle: 'Flutter Receipt Printer Connectivity Package',
      category: 'PUB.DEV PACKAGE',
      platformTag: 'Hardware Plugin',
      description:
          'Flutter plugin connecting Android devices to thermal receipt printers over Wi-Fi, Bluetooth, and USB, including native support for Sunmi built-in POS printers.',
      highlights: [
        'Connects Android apps to thermal receipt printers over Wi-Fi, Bluetooth, and USB.',
        'Includes native integration support for Sunmi built-in POS hardware printers.',
        'Engineered from real multi-branch restaurant POS production needs.',
      ],
      tags: ['Flutter', 'Dart', 'Android', 'Wi-Fi / BT / USB', 'Sunmi POS'],
      accentColor: Color(0xFF00FF88),
      icon: Icons.print_rounded,
      externalUrl: 'https://pub.dev/packages/posprint_kit',
      externalLabel: 'pub.dev',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double titleSize = ResponsiveLayout.value<double>(
      context,
      mobile: 32,
      tablet: 40,
      desktop: 48,
    );
    final double bannerHeadingSize = ResponsiveLayout.value<double>(
      context,
      mobile: 30,
      tablet: 42,
      desktop: 52,
    );

    return Column(
      children: [
        SectionContainer(
          backgroundColor: const Color(0xFF0A111C),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTagName(title: 'FEATURED WORK'),
              const SizedBox(height: 16),
              Text(
                "Apps & packages I've built.",
                style: GoogleFonts.poppins(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                  letterSpacing: -1,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Click any project or published package to inspect architecture details, key deliverables, and links.',
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade400,
                  fontSize: 15.5,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 40),
              const FeaturedProjectCard(project: _featuredProject),
              const SizedBox(height: 24),
              _ResponsiveProjectGrid(projects: _projects),
              const SizedBox(height: 48),
              const SectionTagName(title: 'OPEN-SOURCE PACKAGES (PUB.DEV)'),
              const SizedBox(height: 18),
              _ResponsiveProjectGrid(projects: _packages),
            ],
          ),
        ),

        // Built with Flutter Banner
        SectionContainer(
          backgroundColor: const Color(0xFF060C16),
          verticalPadding: ResponsiveLayout.value<double>(
            context,
            mobile: 48,
            tablet: 60,
            desktop: 72,
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A111C),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF00FFFF).withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  'FLUTTER ENGINEER',
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF00FFFF),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'Built with ',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: bannerHeadingSize,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -1.4,
                    ),
                  ),
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Color(0xFF00FFFF), Color(0xFFD500F9)],
                    ).createShader(bounds),
                    child: Text(
                      'Flutter.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: bannerHeadingSize,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -1.4,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                'Engineered for scale.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: bannerHeadingSize,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -1.4,
                ),
              ),
              const SizedBox(height: 18),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 660),
                child: Text(
                  'Every pixel, every offline sync queue, and every payment workflow — crafted for reliability across Android, iOS, Web, and Desktop.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade400,
                    fontSize: 14.5,
                    height: 1.65,
                  ),
                ),
              ),
              const SizedBox(height: 36),
              const Wrap(
                spacing: 14,
                runSpacing: 14,
                alignment: WrapAlignment.center,
                children: [
                  FloatingBadge(text: 'Android', delayMs: 0),
                  FloatingBadge(text: 'iOS', delayMs: 150),
                  FloatingBadge(text: 'Web', delayMs: 300),
                  FloatingBadge(text: 'Desktop', delayMs: 450),
                  FloatingBadge(text: 'BLoC & Clean Arch', delayMs: 600),
                  FloatingBadge(text: 'Offline-First', delayMs: 750),
                  FloatingBadge(text: 'pub.dev Author', delayMs: 900),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ResponsiveProjectGrid extends StatelessWidget {
  final List<PortfolioProject> projects;

  const _ResponsiveProjectGrid({required this.projects});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final int columns = width < 680 ? 1 : 2;
        const double spacing = 20;
        final double cardWidth = (width - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: projects.map((project) {
            return SizedBox(
              width: cardWidth,
              child: ProjectCard(project: project),
            );
          }).toList(),
        );
      },
    );
  }
}
