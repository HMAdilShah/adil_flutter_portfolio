import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';

// ──────────────────────────────────────────────
// GRADIENT TEXT
// ──────────────────────────────────────────────
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;

  const GradientText(
    this.text, {
    super.key,
    required this.style,
    this.gradient = AppColors.accentGrad,
  });

  @override
  Widget build(BuildContext context) => ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (b) =>
            gradient.createShader(Rect.fromLTWH(0, 0, b.width, b.height)),
        child: Text(text, style: style),
      );
}

// ──────────────────────────────────────────────
// GLASS CARD
// ──────────────────────────────────────────────
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final Color? borderColor;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.radius = 20,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.bgCard.withOpacity(0.7),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: borderColor ?? AppColors.border,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// NEON CARD
// ──────────────────────────────────────────────
class NeonCard extends StatelessWidget {
  final Widget child;
  final Color accentColor;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final VoidCallback? onTap;

  const NeonCard({
    super.key,
    required this.child,
    required this.accentColor,
    this.padding,
    this.radius = 16,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: padding,
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: accentColor.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: accentColor.withOpacity(0.1),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

// ──────────────────────────────────────────────
// PRIMARY BUTTON
// ──────────────────────────────────────────────
class PrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final Widget? icon;
  final Color? color;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.color,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          transform: Matrix4.identity()..translate(0.0, _hov ? -3.0 : 0.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: widget.color != null
                  ? [widget.color!, widget.color!.withOpacity(0.8)]
                  : [AppColors.accent, AppColors.indigo],
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: (widget.color ?? AppColors.accent)
                    .withOpacity(_hov ? 0.45 : 0.25),
                blurRadius: _hov ? 28 : 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[widget.icon!, const SizedBox(width: 8)],
              Text(
                widget.label,
                style: GoogleFonts.syne(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// OUTLINE BUTTON
// ──────────────────────────────────────────────
class OutlineButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final Widget? icon;

  const OutlineButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
  });

  @override
  State<OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<OutlineButton> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
          transform: Matrix4.identity()..translate(0.0, _hov ? -2.0 : 0.0),
          decoration: BoxDecoration(
            color: _hov ? AppColors.accentBright.withOpacity(0.08) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hov
                  ? AppColors.accentBright
                  : AppColors.accentBright.withOpacity(0.4),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[widget.icon!, const SizedBox(width: 8)],
              Text(
                widget.label,
                style: GoogleFonts.syne(
                  color: AppColors.accentBright,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// AVAILABILITY BADGE
// ──────────────────────────────────────────────
class AvailabilityBadge extends StatefulWidget {
  const AvailabilityBadge({super.key});

  @override
  State<AvailabilityBadge> createState() => _AvailabilityBadgeState();
}

class _AvailabilityBadgeState extends State<AvailabilityBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _pulse = Tween(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.teal.withOpacity(0.08),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.teal.withOpacity(0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _pulse,
            builder: (_, __) => Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.teal,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.teal.withOpacity(_pulse.value),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'Open to opportunities',
            style: GoogleFonts.dmSans(
              color: AppColors.teal,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// SECTION EYEBROW
// ──────────────────────────────────────────────
class SectionEyebrow extends StatelessWidget {
  final String text;
  const SectionEyebrow(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 28, height: 1, color: AppColors.accent.withOpacity(0.5)),
        const SizedBox(width: 8),
        Text(
          text.toUpperCase(),
          style: GoogleFonts.dmSans(
            color: AppColors.accent,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.5,
          ),
        ),
        const SizedBox(width: 8),
        Container(width: 28, height: 1, color: AppColors.accent.withOpacity(0.5)),
      ],
    );
  }
}

// ──────────────────────────────────────────────
// TAG CHIP
// ──────────────────────────────────────────────
class TagChip extends StatelessWidget {
  final String label;
  final Color? color;

  const TagChip(this.label, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.accentBright;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.withOpacity(0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: c.withOpacity(0.25)),
      ),
      child: Text(
        label,
        style: GoogleFonts.dmSans(
          color: c,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// ANIMATED CANVAS BACKGROUND
// ──────────────────────────────────────────────
class CanvasBackground extends StatefulWidget {
  final Widget child;
  const CanvasBackground({super.key, required this.child});

  @override
  State<CanvasBackground> createState() => _CanvasBackgroundState();
}

class _CanvasBackgroundState extends State<CanvasBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  final _particles = <_Pt>[];
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 30))
      ..repeat();
    for (int i = 0; i < 50; i++) {
      _particles.add(_Pt(_rng));
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(gradient: AppColors.bgGrad),
        ),
        AnimatedBuilder(
          animation: _ctrl,
          builder: (_, __) => CustomPaint(
            painter: _BgPainter(_particles, _ctrl.value),
            size: Size.infinite,
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _Pt {
  double x, y, vx, vy, r, o;
  _Pt(Random rng)
      : x = rng.nextDouble(),
        y = rng.nextDouble(),
        vx = (rng.nextDouble() - 0.5) * 0.0008,
        vy = (rng.nextDouble() - 0.5) * 0.0008,
        r = rng.nextDouble() * 1.8 + 0.4,
        o = rng.nextDouble() * 0.4 + 0.08;
}

class _BgPainter extends CustomPainter {
  final List<_Pt> pts;
  final double t;
  _BgPainter(this.pts, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    // Grid lines
    final gridPaint = Paint()
      ..color = const Color(0xFF3880FF).withOpacity(0.04)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 80) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 80) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Glowing orbs
    _drawOrb(canvas, size, size.width * 0.85, size.height * 0.15, 220,
        const Color(0x123B82F6));
    _drawOrb(canvas, size, size.width * 0.1, size.height * 0.8, 280,
        const Color(0x106366F1));
    _drawOrb(canvas, size, size.width * 0.5, size.height * 0.4, 350,
        const Color(0x0814B8A6));

    // Particles
    final paint = Paint();
    for (final p in pts) {
      final x = ((p.x + p.vx * t * 1000) % 1.0) * size.width;
      final y = ((p.y + p.vy * t * 1000) % 1.0) * size.height;
      paint.color = const Color(0xFF60A5FA).withOpacity(p.o * 0.5);
      canvas.drawCircle(Offset(x, y), p.r, paint);
    }
  }

  void _drawOrb(Canvas canvas, Size size, double cx, double cy, double r, Color c) {
    final rg = RadialGradient(colors: [c, Colors.transparent]);
    final paint = Paint()
      ..shader = rg.createShader(Rect.fromCircle(center: Offset(cx, cy), radius: r));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(_BgPainter old) => true;
}

// ──────────────────────────────────────────────
// HOVERABLE CARD WRAPPER
// ──────────────────────────────────────────────
class HoverCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double elevateBy;

  const HoverCard({
    super.key,
    required this.child,
    this.onTap,
    this.elevateBy = 6,
  });

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()
            ..translate(0.0, _hov ? -widget.elevateBy : 0.0),
          child: widget.child,
        ),
      ),
    );
  }
}
