import 'package:material_ui/material_ui.dart';

/// Responsive breakpoints and layout helpers for mobile, tablet, and desktop.
class ResponsiveLayout extends StatelessWidget {
  static const double mobileBreakpoint = 768;
  static const double tabletBreakpoint = 1100;
  static const double compactNavBreakpoint = 1024;
  static const double maxContentWidth = 1200;

  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobileBreakpoint;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletBreakpoint;

  static bool isCompactNav(BuildContext context) =>
      MediaQuery.sizeOf(context).width < compactNavBreakpoint;

  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileBreakpoint) return mobile;
    if (width < tabletBreakpoint) return tablet ?? desktop;
    return desktop;
  }

  static double horizontalPaddingForWidth(double width) {
    if (width < mobileBreakpoint) return 20;
    if (width < tabletBreakpoint) return 36;
    return 48;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < mobileBreakpoint) {
          return mobile;
        }
        if (constraints.maxWidth < tabletBreakpoint) {
          return tablet ?? desktop;
        }
        return desktop;
      },
    );
  }
}

/// Centers section content within [ResponsiveLayout.maxContentWidth]
/// and applies consistent breakpoint-aware horizontal and vertical padding.
class SectionContainer extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final double? verticalPadding;
  final Border? border;

  const SectionContainer({
    super.key,
    required this.child,
    this.backgroundColor,
    this.verticalPadding,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = ResponsiveLayout.horizontalPaddingForWidth(width);
    final vertical =
        verticalPadding ??
        ResponsiveLayout.value<double>(
          context,
          mobile: 48,
          tablet: 68,
          desktop: 88,
        );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: backgroundColor, border: border),
      padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: ResponsiveLayout.maxContentWidth,
          ),
          child: child,
        ),
      ),
    );
  }
}
