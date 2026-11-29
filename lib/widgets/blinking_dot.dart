import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BlinkingDot extends StatefulWidget {
  final Color color;
  final double size;
  final Duration duration;

  const BlinkingDot({
    super.key,
    this.color = const Color(0xFF00FFFF),
    this.size = 10.0,
    this.duration = const Duration(milliseconds: 800),
  });

  @override
  State<BlinkingDot> createState() => _BlinkingDotState();
}

class _BlinkingDotState extends State<BlinkingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _blinkController;

  @override
  void initState() {
    super.initState();
    _blinkController = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _blinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _blinkController,
      child: Container(
        height: widget.size.h, // Uses screenutil for height
        width: widget.size.w, // Uses screenutil for width
        decoration: BoxDecoration(shape: BoxShape.circle, color: widget.color),
      ),
    );
  }
}
