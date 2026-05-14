import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/portfolio_controller.dart';
import '../../models/project_model.dart';
import '../../utils/app_theme.dart';
import '../../widgets/shared_widgets.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PortfolioController>();
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: hPad(context)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 48),
            FadeInDown(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionEyebrow('Portfolio'),
                  const SizedBox(height: 14),
                  GradientText(
                    'My Projects',
                    style: GoogleFonts.syne(
                      fontSize: isDesktop(context) ? 52 : 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1.5,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '35+ apps shipped across diverse domains — enterprise ERP to consumer health, B2B marketplaces to social platforms.',
                    style: GoogleFonts.dmSans(
                      color: AppColors.textSecondary,
                      fontSize: isDesktop(context) ? 16 : 14,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            FadeInUp(
              delay: const Duration(milliseconds: 100),
              child: _FilterBar(ctrl: ctrl),
            ),
            const SizedBox(height: 32),
            // FIX: Use GetX widget instead of Obx so observable is properly tracked.
            // Obx requires at least one .value access directly inside its builder scope.
            // We use GetX<PortfolioController> which avoids the scope detection issue.
            GetX<PortfolioController>(
              builder: (c) {
                final projects = c.filtered.toList();
                if (isDesktop(context)) {
                  return _DesktopGrid(projects: projects);
                }
                return _MobileList(projects: projects);
              },
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// FILTER BAR
// ─────────────────────────────────────────
class _FilterBar extends StatelessWidget {
  final PortfolioController ctrl;
  const _FilterBar({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final activeFilter = ctrl.projectFilter.value; // explicit .value read inside Obx
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: ProjectData.categories.map((cat) {
            final isActive = activeFilter == cat;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _FilterChip(
                label: cat,
                isActive: isActive,
                onTap: () => ctrl.setFilter(cat),
              ),
            );
          }).toList(),
        ),
      );
    });
  }
}

class _FilterChip extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  const _FilterChip({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
          decoration: BoxDecoration(
            color: widget.isActive
                ? AppColors.accent
                : (_hov ? AppColors.accent.withOpacity(0.08) : AppColors.bgCard),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(
              color: widget.isActive
                  ? AppColors.accent
                  : (_hov ? AppColors.accent : AppColors.border),
            ),
            boxShadow: widget.isActive
                ? [BoxShadow(color: AppColors.accentGlow, blurRadius: 14)]
                : null,
          ),
          child: Text(
            widget.label,
            style: GoogleFonts.dmSans(
              color: widget.isActive
                  ? Colors.white
                  : (_hov ? AppColors.accentBright : AppColors.textSecondary),
              fontWeight: widget.isActive ? FontWeight.w700 : FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// DESKTOP GRID — 3 columns
// ─────────────────────────────────────────
class _DesktopGrid extends StatelessWidget {
  final List<ProjectModel> projects;
  const _DesktopGrid({required this.projects});

  @override
  Widget build(BuildContext context) {
    final rows = <List<ProjectModel>>[];
    for (int i = 0; i < projects.length; i += 3) {
      rows.add(
        projects.sublist(i, i + 3 > projects.length ? projects.length : i + 3),
      );
    }
    return Column(
      children: rows.asMap().entries.map((rowEntry) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: rowEntry.value.asMap().entries.map((e) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: e.key < rowEntry.value.length - 1 ? 20 : 0,
                  ),
                  child: FadeInUp(
                    delay: Duration(
                        milliseconds: (rowEntry.key * 3 + e.key) * 70),
                    child: _ProjectCard(project: e.value),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}

// ─────────────────────────────────────────
// MOBILE LIST — single column
// ─────────────────────────────────────────
class _MobileList extends StatelessWidget {
  final List<ProjectModel> projects;
  const _MobileList({required this.projects});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: projects.asMap().entries.map((e) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: FadeInUp(
            delay: Duration(milliseconds: e.key * 60),
            child: _ProjectCard(project: e.value),
          ),
        );
      }).toList(),
    );
  }
}

// ─────────────────────────────────────────
// PROJECT CARD
// ─────────────────────────────────────────
class _ProjectCard extends StatefulWidget {
  final ProjectModel project;
  const _ProjectCard({required this.project});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hov = false;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => setState(() => _expanded = !_expanded),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          transform: Matrix4.identity()..translate(0.0, _hov ? -6.0 : 0.0),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _hov || _expanded
                  ? p.accentColor.withOpacity(0.5)
                  : p.accentColor.withOpacity(0.18),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: p.accentColor
                    .withOpacity(_hov || _expanded ? 0.18 : 0.06),
                blurRadius: _hov ? 32 : 12,
                spreadRadius: _hov ? 2 : 0,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                child: SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        transform: Matrix4.identity()
                          ..scale(_hov ? 1.05 : 1.0),
                        child: Image.asset(
                          p.imagePath,
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                          errorBuilder: (_, __, ___) => Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  p.accentColor.withOpacity(0.4),
                                  p.accentColor.withOpacity(0.1),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    p.title[0],
                                    style: GoogleFonts.syne(
                                      fontSize: 52,
                                      color: p.accentColor,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  Text(
                                    p.title,
                                    style: GoogleFonts.syne(
                                      fontSize: 13,
                                      color: p.accentColor.withOpacity(0.7),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0, left: 0, right: 0,
                        child: Container(
                          height: 70,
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
                        top: 12, right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: p.accentColor.withOpacity(0.88),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            p.category,
                            style: GoogleFonts.dmSans(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 12, left: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.55),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            p.year,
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
              // Body
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            p.title,
                            style: GoogleFonts.syne(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: 17,
                            ),
                          ),
                        ),
                        AnimatedRotation(
                          turns: _expanded ? 0.5 : 0,
                          duration: const Duration(milliseconds: 250),
                          child: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: p.accentColor,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    AnimatedCrossFade(
                      firstChild: Text(
                        p.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.dmSans(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                          height: 1.6,
                        ),
                      ),
                      secondChild: Text(
                        p.description,
                        style: GoogleFonts.dmSans(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                          height: 1.6,
                        ),
                      ),
                      crossFadeState: _expanded
                          ? CrossFadeState.showSecond
                          : CrossFadeState.showFirst,
                      duration: const Duration(milliseconds: 250),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: p.tags
                          .map((t) => TagChip(t, color: p.accentColor))
                          .toList(),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: p.accentColor,
                            boxShadow: [
                              BoxShadow(
                                color: p.accentColor.withOpacity(0.5),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _expanded ? 'Tap to collapse' : 'Tap to read more',
                          style: GoogleFonts.dmSans(
                            color: p.accentColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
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
