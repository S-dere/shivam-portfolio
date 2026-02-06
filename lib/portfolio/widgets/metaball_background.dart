import 'dart:math';
import 'package:flutter/material.dart';

class MetaballBackground extends StatefulWidget {
  final ValueNotifier<Offset> cursorPos;
  final ValueNotifier<bool> isHovering;

  const MetaballBackground({
    super.key,
    required this.cursorPos,
    required this.isHovering,
  });

  @override
  State<MetaballBackground> createState() => _MetaballBackgroundState();
}

class _MetaballBackgroundState extends State<MetaballBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = List.generate(40, (index) => Particle());
  final List<FollowerParticle> _followerParticles = List.generate(15, (index) => FollowerParticle());

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_controller, widget.cursorPos, widget.isHovering]),
      builder: (context, child) {
        for (var particle in _particles) {
          particle.update(
            widget.cursorPos.value,
            widget.isHovering.value,
            MediaQuery.of(context).size,
          );
        }
        if (widget.isHovering.value) {
          for (var particle in _followerParticles) {
            particle.update(widget.cursorPos.value);
          }
        }
        return CustomPaint(
          painter: MetaballPainter(_particles, _followerParticles, widget.isHovering.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class Particle {
  Offset position = Offset(Random().nextDouble(), Random().nextDouble());
  Offset velocity = Offset.zero;
  Offset acceleration = Offset.zero;
  double radius = Random().nextDouble() * 80 + 30;
  
  // Floating base movement
  final Offset _drift = Offset(
    (Random().nextDouble() - 0.5) * 0.001,
    (Random().nextDouble() - 0.5) * 0.001,
  );
  
  // Physics constants
  static const double repulsionRadius = 250.0;
  static const double repulsionStrength = 0.8;
  static const double friction = 0.95;
  static const double maxVelocity = 0.01;

  void update(Offset cursor, bool isHovering, Size size) {
    // 1. Reset acceleration
    acceleration = _drift;

    // 2. Mouse Repulsion
    if (isHovering && size.width > 0 && size.height > 0) {
      final pixelPos = Offset(position.dx * size.width, position.dy * size.height);
      final dist = (pixelPos - cursor).distance;

      if (dist < repulsionRadius && dist > 0) {
        // Use exponential falloff for smoother feel
        double force = (1.0 - dist / repulsionRadius);
        force = force * force; // Quadratic falloff
        
        final reaction = (pixelPos - cursor) / dist;
        acceleration += Offset(
          (reaction.dx * force * repulsionStrength) / size.width,
          (reaction.dy * force * repulsionStrength) / size.height,
        );
      }
    }

    // 3. Update velocity and position
    velocity += acceleration;
    
    // Clamp velocity to prevent glitches
    if (velocity.distance > maxVelocity) {
      velocity = (velocity / velocity.distance) * maxVelocity;
    }
    
    position += velocity;

    // 4. Wrap around screen smoothly
    if (position.dx < -0.2) position = Offset(1.2, position.dy);
    if (position.dx > 1.2) position = Offset(-0.2, position.dy);
    if (position.dy < -0.2) position = Offset(position.dx, 1.2);
    if (position.dy > 1.2) position = Offset(position.dx, -0.2);

    // 5. Apply friction
    velocity *= friction;
  }
}

class FollowerParticle {
  Offset position = Offset.zero;
  double speed = Random().nextDouble() * 0.05 + 0.02;
  double radius = Random().nextDouble() * 3 + 1;
  double jitter = Random().nextDouble() * 20;

  void update(Offset target) {
    if (position == Offset.zero) position = target;
    
    // Add jitter
    final targetWithJitter = Offset(
      target.dx + (Random().nextDouble() - 0.5) * 40,
      target.dy + (Random().nextDouble() - 0.5) * 40,
    );
    
    position = Offset.lerp(position, targetWithJitter, speed)!;
  }
}

class MetaballPainter extends CustomPainter {
  final List<Particle> particles;
  final List<FollowerParticle> followerParticles;
  final bool isHovering;

  MetaballPainter(this.particles, this.followerParticles, this.isHovering);

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Draw large background metaballs
    final backgroundPaint = Paint()
      ..color = const Color(0xFF00F2FF).withValues(alpha: 0.25) // Increased visibility
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 60);

    for (var particle in particles) {
      canvas.drawCircle(
        Offset(particle.position.dx * size.width, particle.position.dy * size.height),
        particle.radius,
        backgroundPaint,
      );
    }

    // 2. Draw cursor follower dots
    if (isHovering && followerParticles.isNotEmpty) {
      final followerPaint = Paint()
        ..color = const Color(0xFF00F2FF).withValues(alpha: 0.8)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

      for (var particle in followerParticles) {
        // Ensure we don't draw at exactly (0,0) before first update
        if (particle.position != Offset.zero) {
          canvas.drawCircle(
            particle.position,
            particle.radius,
            followerPaint,
          );
        }
      }
      
      // Add a subtle glow area around cursor
      final averagePos = _getAveragePosition();
      if (averagePos != Offset.zero) {
        final glowPaint = Paint()
          ..shader = RadialGradient(
            colors: [
              const Color(0xFF00F2FF).withValues(alpha: 0.3),
              Colors.transparent,
            ],
          ).createShader(Rect.fromCircle(center: averagePos, radius: 200));
        
        canvas.drawCircle(averagePos, 200, glowPaint);
      }
    }
  }

  Offset _getAveragePosition() {
    if (followerParticles.isEmpty) return Offset.zero;
    double x = 0;
    double y = 0;
    int count = 0;
    for (var p in followerParticles) {
      if (p.position != Offset.zero) {
        x += p.position.dx;
        y += p.position.dy;
        count++;
      }
    }
    return count == 0 ? Offset.zero : Offset(x / count, y / count);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
