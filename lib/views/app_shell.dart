import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/portfolio_controller.dart';
import '../utils/app_theme.dart';
import '../widgets/shared_widgets.dart';
import 'home/home_screen.dart';
import 'projects/projects_screen.dart';
import 'about/about_screen.dart';
import 'contact/contact_screen.dart';

class AppShell extends StatelessWidget {
  final int initialIndex;
  const AppShell({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PortfolioController>();
    // Sync nav index from route
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (ctrl.navIndex.value != initialIndex) {
        ctrl.navIndex.value = initialIndex;
      }
    });

    final screens = const [
      HomeScreen(),
      ProjectsScreen(),
      AboutScreen(),
      ContactScreen(),
    ];

    final isDesk = isDesktop(context);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CanvasBackground(
        child: Stack(
          children: [
            Column(
              children: [
                _TopNav(ctrl: ctrl),
                Expanded(
                  child: Obx(() => AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        switchInCurve: Curves.easeOut,
                        transitionBuilder: (child, anim) => FadeTransition(
                          opacity: anim,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.04),
                              end: Offset.zero,
                            ).animate(anim),
                            child: child,
                          ),
                        ),
                        child: KeyedSubtree(
                          key: ValueKey(ctrl.navIndex.value),
                          child: screens[ctrl.navIndex.value],
                        ),
                      )),
                ),
                if (!isDesk) _BottomNav(ctrl: ctrl),
              ],
            ),
            // Mobile overlay nav
            Obx(() => ctrl.mobileNavOpen.value
                ? _MobileNavOverlay(ctrl: ctrl)
                : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// TOP NAV BAR
// ──────────────────────────────────────────────
class _TopNav extends StatelessWidget {
  final PortfolioController ctrl;
  const _TopNav({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final isDesk = isDesktop(context);
    return Container(
      height: 66,
      padding: EdgeInsets.symmetric(horizontal: hPad(context)),
      decoration: BoxDecoration(
        color: AppColors.bg.withOpacity(0.88),
        border: const Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: Row(
        children: [
          // Logo
          GestureDetector(
            onTap: () => ctrl.navigateTo(0),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      gradient: AppColors.accentGrad,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accentGlow,
                          blurRadius: 16,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        'AH',
                        style: GoogleFonts.syne(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  if (isDesk)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Adil Hussein',
                          style: GoogleFonts.syne(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          'Flutter Developer',
                          style: GoogleFonts.dmSans(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const Spacer(),
          if (isDesk) ...[
            _NavItem(label: 'Home', index: 0, ctrl: ctrl),
            _NavItem(label: 'Projects', index: 1, ctrl: ctrl),
            _NavItem(label: 'About', index: 2, ctrl: ctrl),
            const SizedBox(width: 8),
            Obx(() => GestureDetector(
                  onTap: () => ctrl.navigateTo(3),
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 9),
                      decoration: BoxDecoration(
                        gradient: ctrl.navIndex.value == 3
                            ? AppColors.accentGrad
                            : null,
                        color: ctrl.navIndex.value == 3
                            ? null
                            : AppColors.accent,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.accentGlow,
                            blurRadius: 14,
                          ),
                        ],
                      ),
                      child: Text(
                        'Contact',
                        style: GoogleFonts.syne(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                )),
          ] else ...[
            GestureDetector(
              onTap: ctrl.toggleMobileNav,
              child: Container(
                padding: const EdgeInsets.all(8),
                child: Obx(() => Icon(
                      ctrl.mobileNavOpen.value ? Icons.close : Icons.menu_rounded,
                      color: AppColors.textPrimary,
                      size: 24,
                    )),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final int index;
  final PortfolioController ctrl;

  const _NavItem({
    required this.label,
    required this.index,
    required this.ctrl,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isActive = widget.ctrl.navIndex.value == widget.index;
      return MouseRegion(
        onEnter: (_) => setState(() => _hov = true),
        onExit: (_) => setState(() => _hov = false),
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => widget.ctrl.navigateTo(widget.index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: (isActive || _hov)
                  ? AppColors.accent.withOpacity(0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              widget.label,
              style: GoogleFonts.dmSans(
                color: isActive ? AppColors.accentBright : AppColors.textSecondary,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    });
  }
}

// ──────────────────────────────────────────────
// BOTTOM NAV (mobile)
// ──────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final PortfolioController ctrl;
  const _BottomNav({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: AppColors.bgCard.withOpacity(0.95),
        border: const Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _BNavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                index: 0,
                ctrl: ctrl,
              ),
              _BNavItem(
                icon: Icons.apps_rounded,
                label: 'Projects',
                index: 1,
                ctrl: ctrl,
              ),
              _BNavItem(
                icon: Icons.person_rounded,
                label: 'About',
                index: 2,
                ctrl: ctrl,
              ),
              _BNavItem(
                icon: Icons.mail_rounded,
                label: 'Contact',
                index: 3,
                ctrl: ctrl,
              ),
            ],
          )),
    );
  }
}

class _BNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final PortfolioController ctrl;

  const _BNavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.ctrl,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = ctrl.navIndex.value == index;
    return GestureDetector(
      onTap: () => ctrl.navigateTo(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppColors.accent.withOpacity(0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.accent : AppColors.textMuted,
              size: 22,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.dmSans(
                color: isActive ? AppColors.accent : AppColors.textMuted,
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// MOBILE OVERLAY NAV
// ──────────────────────────────────────────────
class _MobileNavOverlay extends StatelessWidget {
  final PortfolioController ctrl;
  const _MobileNavOverlay({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ctrl.closeMobileNav,
      child: Container(
        color: AppColors.bg.withOpacity(0.96),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _MobNavLink('Home', 0, ctrl),
              _MobNavLink('Projects', 1, ctrl),
              _MobNavLink('About', 2, ctrl),
              _MobNavLink('Contact', 3, ctrl),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobNavLink extends StatelessWidget {
  final String label;
  final int index;
  final PortfolioController ctrl;

  const _MobNavLink(this.label, this.index, this.ctrl);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ctrl.navigateTo(index);
        ctrl.closeMobileNav();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Text(
          label,
          style: GoogleFonts.syne(
            color: AppColors.textPrimary,
            fontSize: 32,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
