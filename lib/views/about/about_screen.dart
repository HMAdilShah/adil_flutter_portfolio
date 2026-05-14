import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/portfolio_controller.dart';
import '../../utils/app_theme.dart';
import '../../widgets/shared_widgets.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesk = isDesktop(context);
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
                  const SectionEyebrow('Background'),
                  const SizedBox(height: 14),
                  GradientText(
                    'About Me',
                    style: GoogleFonts.syne(
                      fontSize: isDesk ? 52 : 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Mobile-first developer with a passion for clean code, great UX, and shipping products that matter.',
                    style: GoogleFonts.dmSans(
                      color: AppColors.textSecondary,
                      fontSize: isDesk ? 16 : 14,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            if (isDesk)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 320, child: _ProfileSidebar()),
                  const SizedBox(width: 48),
                  Expanded(child: _RightContent()),
                ],
              )
            else
              Column(
                children: [
                  _ProfileSidebar(),
                  const SizedBox(height: 36),
                  _RightContent(),
                ],
              ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// PROFILE SIDEBAR
// ─────────────────────────────────────────
class _ProfileSidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FadeInLeft(
      child: Column(
        children: [
          _ProfileCard(),
          const SizedBox(height: 20),
          _DomainsCard(),
          const SizedBox(height: 20),
          _EducationCard(),
        ],
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.accentGrad,
              boxShadow: [
                BoxShadow(
                    color: AppColors.accentGlow, blurRadius: 28, spreadRadius: 2),
              ],
            ),
            child: Center(
              child: Text(
                'AH',
                style: GoogleFonts.syne(
                    color: Colors.white, fontWeight: FontWeight.w800, fontSize: 28),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'H. M. Adil Hussein',
            style: GoogleFonts.syne(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'Senior Flutter Developer',
            style: GoogleFonts.dmSans(
                color: AppColors.accentBright,
                fontSize: 13,
                fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            '8+ Years Experience · Flutter Expert',
            style: GoogleFonts.dmSans(
                color: AppColors.textMuted, fontSize: 11),
          ),
          const SizedBox(height: 20),
          _infoRow('📍', 'Lahore, Pakistan'),
          const SizedBox(height: 8),
          _infoRow('📧', 'adilshah8910@gmail.com'),
          const SizedBox(height: 8),
          _infoRow('📞', '+92 320 4878519'),
        ],
      ),
    );
  }

  Widget _infoRow(String icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.accentGlow.withOpacity(0.04),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(icon, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.dmSans(
                  color: AppColors.textPrimary, fontSize: 12, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _EducationCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final edu = [
      {
        'degree': 'BS Computer Science',
        'inst': 'Islamia University, Bahawalpur',
        'year': '2013 – 2017',
        'grade': 'CGPA 3.14',
        'color': AppColors.accent,
      },
      {
        'degree': 'FSc (Pre-Engineering)',
        'inst': 'MAO College, Lahore',
        'year': '2011 – 2013',
        'grade': 'Grade A',
        'color': AppColors.teal,
      },
      {
        'degree': 'Matriculation',
        'inst': 'Lahore',
        'year': '2008 – 2010',
        'grade': 'Grade A',
        'color': AppColors.gold,
      },
    ];

    return NeonCard(
      accentColor: AppColors.gold,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Education',
            style: GoogleFonts.syne(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 14),
          ),
          const SizedBox(height: 16),
          ...edu.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.only(top: 5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: e['color'] as Color,
                        boxShadow: [
                          BoxShadow(
                              color: (e['color'] as Color).withOpacity(0.4),
                              blurRadius: 6)
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e['degree'] as String,
                            style: GoogleFonts.syne(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w700,
                                fontSize: 12),
                          ),
                          Text(
                            e['inst'] as String,
                            style: GoogleFonts.dmSans(
                                color: AppColors.textSecondary, fontSize: 11),
                          ),
                          Row(
                            children: [
                              Text(
                                e['year'] as String,
                                style: GoogleFonts.dmSans(
                                    color: e['color'] as Color,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '· ${e['grade']}',
                                style: GoogleFonts.dmSans(
                                    color: AppColors.textMuted, fontSize: 10),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _DomainsCard extends StatelessWidget {
  final _domains = const [
    'ERP', 'POS', 'Healthcare', 'FMCG', 'Real Estate',
    'CRM', 'Social', 'Streaming', 'B2B', 'IoT', 'AI/ML', 'Dashboards',
  ];

  @override
  Widget build(BuildContext context) {
    return NeonCard(
      accentColor: AppColors.indigo,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Domains Worked',
            style: GoogleFonts.syne(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 14),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: _domains
                .map((d) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.indigo.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            color: AppColors.indigo.withOpacity(0.25)),
                      ),
                      child: Text(
                        d,
                        style: GoogleFonts.dmSans(
                          color: const Color(0xFFA5B4FC),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// RIGHT CONTENT
// ─────────────────────────────────────────
class _RightContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeInRight(child: _SkillsSection()),
        const SizedBox(height: 44),
        FadeInRight(
          delay: const Duration(milliseconds: 150),
          child: _ExperienceSection(),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
// SKILLS
// ─────────────────────────────────────────
class _SkillsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PortfolioController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle('Skills & Expertise'),
        const SizedBox(height: 22),
        ...ctrl.skills.asMap().entries.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _AnimatedSkillBar(
                  name: e.value['name'] as String,
                  level: e.value['level'] as double,
                  cat: e.value['cat'] as String,
                  delay: e.key * 80,
                ),
              ),
            ),
      ],
    );
  }
}

class _AnimatedSkillBar extends StatefulWidget {
  final String name;
  final double level;
  final String cat;
  final int delay;

  const _AnimatedSkillBar({
    required this.name,
    required this.level,
    required this.cat,
    required this.delay,
  });

  @override
  State<_AnimatedSkillBar> createState() => _AnimatedSkillBarState();
}

class _AnimatedSkillBarState extends State<_AnimatedSkillBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));
    _anim = Tween<double>(begin: 0, end: widget.level).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );
    Future.delayed(Duration(milliseconds: 300 + widget.delay), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.name,
                style: GoogleFonts.dmSans(
                    color: AppColors.textPrimary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                widget.cat,
                style: GoogleFonts.dmSans(
                    color: AppColors.accentBright,
                    fontSize: 9,
                    fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(width: 8),
            AnimatedBuilder(
              animation: _anim,
              builder: (_, __) => Text(
                '${(_anim.value * 100).toInt()}%',
                style: GoogleFonts.syne(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Container(
            height: 5,
            color: AppColors.bgCardLight,
            child: AnimatedBuilder(
              animation: _anim,
              builder: (_, __) => FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: _anim.value,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.accentGrad,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
// EXPERIENCE TIMELINE — full & detailed
// ─────────────────────────────────────────
class _ExperienceSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PortfolioController>();
    final exp = ctrl.experience;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle('Experience'),
        const SizedBox(height: 22),
        ...exp.asMap().entries.map(
              (e) => _TimelineItem(
                data: e.value,
                isLast: e.key == exp.length - 1,
                delay: e.key * 100,
              ),
            ),
      ],
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isLast;
  final int delay;

  const _TimelineItem({
    required this.data,
    required this.isLast,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final color = data['color'] as Color;
    return FadeInUp(
      delay: Duration(milliseconds: delay),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timeline spine
            Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color,
                    border: Border.all(color: AppColors.bg, width: 2),
                    boxShadow: [
                      BoxShadow(
                          color: color.withOpacity(0.5),
                          blurRadius: 8,
                          spreadRadius: 1),
                    ],
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [color.withOpacity(0.4), Colors.transparent],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            // Card
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
                child: _ExpCard(data: data, color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final Color color;
  const _ExpCard({required this.data, required this.color});

  @override
  State<_ExpCard> createState() => _ExpCardState();
}

class _ExpCardState extends State<_ExpCard> {
  bool _hov = false;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final highlights = widget.data['highlights'] as List<String>;
    final projects = widget.data['projects'] as List<String>;

    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () => setState(() => _expanded = !_expanded),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          transform: Matrix4.identity()..translate(_hov ? 4.0 : 0.0, 0.0),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(16),
            border: Border(
              left: BorderSide(color: widget.color, width: 3),
              top: BorderSide(
                  color: _hov
                      ? widget.color.withOpacity(0.35)
                      : AppColors.border),
              right: BorderSide(
                  color: _hov
                      ? widget.color.withOpacity(0.35)
                      : AppColors.border),
              bottom: BorderSide(
                  color: _hov
                      ? widget.color.withOpacity(0.35)
                      : AppColors.border),
            ),
            boxShadow: _hov
                ? [
                    BoxShadow(
                        color: widget.color.withOpacity(0.1),
                        blurRadius: 16)
                  ]
                : null,
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.data['company'] as String,
                            style: GoogleFonts.syne(
                              color: widget.color,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.data['role'] as String,
                            style: GoogleFonts.dmSans(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 13.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: _expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 220),
                      child: Icon(Icons.keyboard_arrow_down_rounded,
                          color: widget.color, size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Meta row
                Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded,
                        color: AppColors.textMuted, size: 11),
                    const SizedBox(width: 5),
                    Text(
                      widget.data['period'] as String,
                      style: GoogleFonts.dmSans(
                          color: AppColors.textSecondary, fontSize: 11),
                    ),
                    const SizedBox(width: 14),
                    const Icon(Icons.location_on_rounded,
                        color: AppColors.textMuted, size: 11),
                    const SizedBox(width: 4),
                    Text(
                      widget.data['location'] as String,
                      style: GoogleFonts.dmSans(
                          color: AppColors.textSecondary, fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Project chips (always visible)
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: projects
                      .map(
                        (proj) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: widget.color.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                                color: widget.color.withOpacity(0.22)),
                          ),
                          child: Text(
                            proj,
                            style: GoogleFonts.dmSans(
                              color: widget.color,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                // Highlights (expand on tap)
                AnimatedCrossFade(
                  crossFadeState: _expanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 250),
                  firstChild: const SizedBox.shrink(),
                  secondChild: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 14),
                      Container(
                        height: 1,
                        color: widget.color.withOpacity(0.15),
                        margin: const EdgeInsets.only(bottom: 12),
                      ),
                      ...highlights.map(
                        (h) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 5,
                                height: 5,
                                margin: const EdgeInsets.only(top: 6, right: 10),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: widget.color,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  h,
                                  style: GoogleFonts.dmSans(
                                    color: AppColors.textSecondary,
                                    fontSize: 12.5,
                                    height: 1.55,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                // Tap hint
                Text(
                  _expanded ? 'Tap to collapse' : 'Tap for details',
                  style: GoogleFonts.dmSans(
                    color: widget.color.withOpacity(0.6),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// SECTION TITLE
// ─────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: GoogleFonts.syne(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(child: Container(height: 1, color: AppColors.border)),
      ],
    );
  }
}
