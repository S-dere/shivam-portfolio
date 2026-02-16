import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_tilt/flutter_tilt.dart';

class AnimatedCard extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final String? title;

  const AnimatedCard({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Tilt(
      borderRadius: BorderRadius.circular(20),
      tiltConfig: TiltConfig(
        angle: 15,
        enableRevert: true,
        enableGestureTouch: !isMobile, // Disable touch on mobile to allow scrolling
        enableGestureHover: true,      // Keep hover enabled for desktop
      ),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withValues(alpha: 0.1),
              Colors.white.withValues(alpha: 0.05),
            ],
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
