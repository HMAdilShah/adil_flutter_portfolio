import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../controllers/portfolio_controller.dart';
import '../../models/project_model.dart';
import '../../utils/app_theme.dart';
import '../../widgets/shared_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesk = isDesktop(context);
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: hPad(context)),
        child: isDesk
            ? _DesktopLayout()
            : _MobileLayout(),
      ),
    );
  }
}

// ─────────────────────────────────────────
// DESKTOP: Two-column hero
// ─────────────────────────────────────────
class _DesktopLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 60),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 5, child: _HeroLeft()),
            const SizedBox(width: 60),
            Expanded(flex: 4, child: _HeroRight()),
          ],
        ),
        const SizedBox(height: 80),
        _TechStack(),
        const SizedBox(height: 80),
        _AllProjectsCarousel(),
        const SizedBox(height: 80),
      ],
    );
  }
}

// ─────────────────────────────────────────
// MOBILE: Stacked layout
// ─────────────────────────────────────────
class _MobileLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 32),
        _HeroLeft(),
        const SizedBox(height: 36),
        _HeroRight(),
        const SizedBox(height: 40),
        _TechStack(),
        const SizedBox(height: 40),
        _AllProjectsCarousel(),
        const SizedBox(height: 80),
      ],
    );
  }
}

// ─────────────────────────────────────────
// HERO LEFT
// ─────────────────────────────────────────
class _HeroLeft extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PortfolioController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeInDown(
          duration: const Duration(milliseconds: 600),
          child: const AvailabilityBadge(),
        ),
        const SizedBox(height: 24),
        FadeInLeft(
          duration: const Duration(milliseconds: 700),
          child: Text(
            'Hey, I\'m',
            style: GoogleFonts.dmSans(
              color: AppColors.textSecondary,
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        const SizedBox(height: 4),
        FadeInLeft(
          duration: const Duration(milliseconds: 800),
          child: GradientText(
            'Adil Hussein',
            style: GoogleFonts.syne(
              fontSize: _nameSize(context),
              fontWeight: FontWeight.w800,
              letterSpacing: -2,
              height: 1.05,
            ),
          ),
        ),
        const SizedBox(height: 12),
        FadeInLeft(
          duration: const Duration(milliseconds: 900),
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.syne(
                fontSize: isDesktop(context) ? 22 : 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              children: const [
                TextSpan(text: 'Senior '),
                TextSpan(
                  text: 'Flutter Developer',
                  style: TextStyle(color: AppColors.accentBright),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        FadeInLeft(
          duration: const Duration(milliseconds: 1000),
          child: Text(
            '7+ years crafting cross-platform apps across ERP, Healthcare, '
            'POS, B2B & Social platforms — 35+ apps shipped on Android & iOS.',
            style: GoogleFonts.dmSans(
              color: AppColors.textSecondary,
              fontSize: isDesktop(context) ? 15.5 : 14,
              height: 1.8,
            ),
          ),
        ),
        const SizedBox(height: 32),
        FadeInUp(
          duration: const Duration(milliseconds: 1000),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              PrimaryButton(
                label: 'View Projects',
                onTap: () => ctrl.navigateTo(1),
                icon: const Icon(Icons.apps_rounded, size: 16, color: Colors.white),
              ),
              PrimaryButton(
                label: 'WhatsApp',
                color: const Color(0xFF22C55E),
                onTap: () => _launchUrl(
                    'https://wa.me/447923116850?text=Hi%20Adil%2C%20I%20saw%20your%20portfolio!'),
                icon: const Icon(Icons.chat_rounded, size: 16, color: Colors.white),
              ),
              OutlineButton(
                label: 'Hire Me',
                onTap: () => ctrl.navigateTo(3),
                icon: const Icon(Icons.arrow_forward_rounded,
                    size: 16, color: AppColors.accentBright),
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
        FadeInUp(
          duration: const Duration(milliseconds: 1100),
          child: _StatsRow(),
        ),
        const SizedBox(height: 32),
        FadeInUp(
          duration: const Duration(milliseconds: 1200),
          child: _ProfileCard(),
        ),
      ],
    );
  }

  double _nameSize(BuildContext ctx) {
    final w = MediaQuery.of(ctx).size.width;
    if (w < 600) return 42;
    if (w < 900) return 54;
    if (w < 1200) return 64;
    return 76;
  }
}

// ─────────────────────────────────────────
// STATS ROW
// ─────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final stats = [
      {'val': '7+', 'lbl': 'Years Exp'},
      {'val': '35+', 'lbl': 'Apps Built'},
      {'val': '11+', 'lbl': 'Live Apps'},
      {'val': '5', 'lbl': 'Companies'},
    ];
    return Row(
      children: stats.asMap().entries.map((e) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: e.key < 3 ? 10 : 0),
            child: NeonCard(
              accentColor: AppColors.accent,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              child: Column(
                children: [
                  GradientText(
                    e.value['val']!,
                    style: GoogleFonts.syne(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    e.value['lbl']!,
                    style: GoogleFonts.dmSans(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ─────────────────────────────────────────
// PROFILE CARD
// ─────────────────────────────────────────
class _ProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.accentGrad,
              boxShadow: [
                BoxShadow(color: AppColors.accentGlow, blurRadius: 20),
              ],
            ),
            child: Center(
              child: Text(
                'AH',
                style: GoogleFonts.syne(
                    color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'H. M. Adil Hussein',
                  style: GoogleFonts.syne(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.location_on_rounded,
                      color: AppColors.accent, size: 13),
                  const SizedBox(width: 4),
                  Text('Burnley, United Kingdom',
                      style: GoogleFonts.dmSans(
                          color: AppColors.textSecondary, fontSize: 12)),
                ]),
                const SizedBox(height: 3),
                Row(children: [
                  const Icon(Icons.school_rounded,
                      color: AppColors.indigo, size: 13),
                  const SizedBox(width: 4),
                  Text('BS CS — Islamia Univ BWP · CGPA 3.14',
                      style: GoogleFonts.dmSans(
                          color: AppColors.textSecondary, fontSize: 12)),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// HERO RIGHT — Showcase Carousel
// ─────────────────────────────────────────
class _HeroRight extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PortfolioController>();
    return Column(
      children: [
        SizedBox(height: isDesktop(context) ? 20 : 0),
        // Floating chips (desktop only)
        if (isDesktop(context)) ...[
          Align(
            alignment: Alignment.centerRight,
            child: _FloatingChip('🎯  GetX Expert'),
          ),
          const SizedBox(height: 8),
        ],
        // Main showcase
        Obx(() {
          final proj = ProjectData.all[ctrl.showcaseIndex.value];
          return GestureDetector(
            onTap: () => _openProjectDetail(context, proj),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Image
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(24)),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 600),
                            child: Image.asset(
                              proj.imagePath,
                              key: ValueKey(proj.id),
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                              errorBuilder: (_, __, ___) => _ImageFallback(proj),
                            ),
                          ),
                          // Gradient overlay
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              height: 80,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    AppColors.bgCard,
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                              ),
                            ),
                          ),
                          // Category badge
                          Positioned(
                            top: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: proj.accentColor.withOpacity(0.85),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                proj.category,
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 12,
                            left: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                proj.year,
                                style: GoogleFonts.dmSans(
                                  color: AppColors.textSecondary,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Info
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          proj.title,
                          style: GoogleFonts.syne(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          proj.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.dmSans(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: proj.tags
                              .take(4)
                              .map((t) =>
                                  TagChip(t, color: proj.accentColor))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                  // Thumbnail strip
                  Container(
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.2),
                      borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(24)),
                    ),
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: ProjectData.all.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 7),
                      itemBuilder: (ctx, i) {
                        final isActive = ctrl.showcaseIndex.value == i;
                        return GestureDetector(
                          onTap: () => ctrl.setShowcase(i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 56,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isActive
                                    ? AppColors.accent
                                    : Colors.transparent,
                                width: 2,
                              ),
                              boxShadow: isActive
                                  ? [
                                      BoxShadow(
                                        color: AppColors.accentGlow,
                                        blurRadius: 8,
                                      )
                                    ]
                                  : null,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Opacity(
                                opacity: isActive ? 1.0 : 0.45,
                                child: Image.asset(
                                  ProjectData.all[i].imagePath,
                                  fit: BoxFit.cover,
                                  alignment: Alignment.topCenter,
                                  errorBuilder: (_, __, ___) => Container(
                                    color: ProjectData.all[i]
                                        .accentColor
                                        .withOpacity(0.3),
                                    child: Center(
                                      child: Text(
                                        ProjectData.all[i].title[0],
                                        style: GoogleFonts.syne(
                                          color:
                                              ProjectData.all[i].accentColor,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
        if (isDesktop(context)) ...[
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: _FloatingChip('📱  iOS & Android'),
          ),
        ],
      ],
    );
  }
}

class _FloatingChip extends StatelessWidget {
  final String text;
  const _FloatingChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 16),
        ],
      ),
      child: Text(
        text,
        style: GoogleFonts.dmSans(
          color: AppColors.textPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// IMAGE FALLBACK
// ─────────────────────────────────────────
class _ImageFallback extends StatelessWidget {
  final ProjectModel proj;
  const _ImageFallback(this.proj);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            proj.accentColor.withOpacity(0.4),
            proj.accentColor.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              proj.title[0],
              style: GoogleFonts.syne(
                fontSize: 56,
                color: proj.accentColor,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              proj.title,
              style: GoogleFonts.syne(
                fontSize: 14,
                color: proj.accentColor.withOpacity(0.7),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// TECH STACK
// ─────────────────────────────────────────
class _TechStack extends StatelessWidget {
  final _tech = const [
    {'icon': '🎯', 'name': 'Flutter', 'c': Color(0xFF3B82F6)},
    {'icon': '⚡', 'name': 'GetX', 'c': Color(0xFF8B5CF6)},
    {'icon': '🔥', 'name': 'Firebase', 'c': Color(0xFFF97316)},
    {'icon': '🗺️', 'name': 'Google Maps', 'c': Color(0xFF22C55E)},
    {'icon': '📡', 'name': 'Agora', 'c': Color(0xFFF59E0B)},
    {'icon': '🌐', 'name': 'REST APIs', 'c': Color(0xFF14B8A6)},
    {'icon': '🍎', 'name': 'iOS', 'c': Color(0xFF6366F1)},
    {'icon': '🤖', 'name': 'Android', 'c': Color(0xFF22C55E)},
    {'icon': '🛡️', 'name': 'Node.js', 'c': Color(0xFF22C55E)},
    {'icon': '🐘', 'name': 'PHP', 'c': Color(0xFF8B5CF6)},
    {'icon': '📦', 'name': 'GetStorage', 'c': Color(0xFFF59E0B)},
    {'icon': '🎨', 'name': 'Figma', 'c': Color(0xFFF43F5E)},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const SectionEyebrow('Tech Stack'),
          ],
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _tech.map((t) {
            return HoverCard(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.bgCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: (t['c'] as Color).withOpacity(0.25),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(t['icon'] as String,
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    Text(
                      t['name'] as String,
                      style: GoogleFonts.dmSans(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
// ALL PROJECTS HORIZONTAL SCROLL
// ─────────────────────────────────────────
class _AllProjectsCarousel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PortfolioController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SectionEyebrow('All Projects'),
            GestureDetector(
              onTap: () => ctrl.navigateTo(1),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: Row(
                  children: [
                    Text(
                      'View All',
                      style: GoogleFonts.dmSans(
                        color: AppColors.accentBright,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_rounded,
                        color: AppColors.accentBright, size: 14),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 240,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: ProjectData.all.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (ctx, i) {
              final proj = ProjectData.all[i];
              return HoverCard(
                onTap: () => _openProjectDetail(context, proj),
                child: Container(
                  width: 180,
                  decoration: BoxDecoration(
                    color: AppColors.bgCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                        color: proj.accentColor.withOpacity(0.25)),
                    boxShadow: [
                      BoxShadow(
                        color: proj.accentColor.withOpacity(0.08),
                        blurRadius: 16,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(18)),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(
                                proj.imagePath,
                                fit: BoxFit.cover,
                                alignment: Alignment.topCenter,
                                errorBuilder: (_, __, ___) =>
                                    _ImageFallback(proj),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  height: 40,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.transparent,
                                        AppColors.bgCard
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              proj.title,
                              style: GoogleFonts.syne(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              proj.category,
                              style: GoogleFonts.dmSans(
                                color: proj.accentColor,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
// PROJECT DETAIL MODAL
// ─────────────────────────────────────────
void _openProjectDetail(BuildContext context, ProjectModel proj) {
  showDialog(
    context: context,
    barrierColor: Colors.black.withOpacity(0.85),
    builder: (_) => _ProjectDetailModal(proj: proj),
  );
}

class _ProjectDetailModal extends StatelessWidget {
  final ProjectModel proj;
  const _ProjectDetailModal({required this.proj});

  @override
  Widget build(BuildContext context) {
    final isDesk = isDesktop(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(isDesk ? 60 : 16),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 700),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: proj.accentColor.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: proj.accentColor.withOpacity(0.15),
              blurRadius: 40,
              spreadRadius: 4,
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Image
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                child: AspectRatio(
                  aspectRatio: 16 / 8,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        proj.imagePath,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                        errorBuilder: (_, __, ___) => _ImageFallback(proj),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.transparent, AppColors.bgCard],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 16,
                        right: 16,
                        child: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.5),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.close, color: Colors.white, size: 18),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 16,
                        left: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: proj.accentColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            proj.category,
                            style: GoogleFonts.dmSans(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            proj.title,
                            style: GoogleFonts.syne(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: 24,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: proj.accentColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            proj.year,
                            style: GoogleFonts.dmSans(
                              color: proj.accentColor,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      proj.description,
                      style: GoogleFonts.dmSans(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                        height: 1.75,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: proj.tags
                          .map((t) => TagChip(t, color: proj.accentColor))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _launchUrl(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) await launchUrl(uri);
}
