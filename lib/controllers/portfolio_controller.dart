import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/project_model.dart';
import '../routes/app_routes.dart';

class PortfolioController extends GetxController {
  final RxInt navIndex = 0.obs;
  final RxString projectFilter = 'All'.obs;
  final RxList<ProjectModel> filtered = <ProjectModel>[].obs;
  final RxInt showcaseIndex = 0.obs;
  final RxBool mobileNavOpen = false.obs;

  final List<String> navRoutes = [
    AppRoutes.home,
    AppRoutes.projects,
    AppRoutes.about,
    AppRoutes.contact,
  ];

  @override
  void onInit() {
    super.onInit();
    filtered.assignAll(ProjectData.all);
    ever(projectFilter, (_) => _applyFilter());
    _startShowcase();
  }

  void _applyFilter() {
    if (projectFilter.value == 'All') {
      filtered.assignAll(ProjectData.all);
    } else {
      filtered.assignAll(
        ProjectData.all
            .where((p) => p.category == projectFilter.value)
            .toList(),
      );
    }
  }

  void setFilter(String cat) => projectFilter.value = cat;

  void navigateTo(int index) {
    navIndex.value = index;
    Get.offAllNamed(navRoutes[index]);
  }

  void setShowcase(int i) => showcaseIndex.value = i;

  void _startShowcase() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 4));
      if (!isClosed) {
        showcaseIndex.value =
            (showcaseIndex.value + 1) % ProjectData.all.length;
      }
      return !isClosed;
    });
  }

  void toggleMobileNav() => mobileNavOpen.value = !mobileNavOpen.value;
  void closeMobileNav() => mobileNavOpen.value = false;

  // ── Skills ──────────────────────────────────────────────────────────────
  List<Map<String, dynamic>> get skills => [
        {'name': 'Flutter / Dart', 'level': 0.96, 'cat': 'Mobile'},
        {'name': 'GetX / Provider / BLoC', 'level': 0.93, 'cat': 'State Mgmt'},
        {'name': 'Firebase (Auth, FCM, Firestore)', 'level': 0.88, 'cat': 'Backend'},
        {'name': 'REST APIs / Dio / Retrofit', 'level': 0.90, 'cat': 'Integration'},
        {'name': 'Native Android (Java / Kotlin)', 'level': 0.83, 'cat': 'Mobile'},
        {'name': 'iOS Development (Swift basics)', 'level': 0.75, 'cat': 'Mobile'},
        {'name': 'Google Maps & Location Services', 'level': 0.88, 'cat': 'Maps'},
        {'name': 'Agora (Video / Audio Calls)', 'level': 0.80, 'cat': 'Real-time'},
        {'name': 'Node.js / PHP API Development', 'level': 0.72, 'cat': 'Backend'},
        {'name': 'Git, GitHub, Bitbucket, Jira', 'level': 0.92, 'cat': 'DevOps'},
        {'name': 'Moor DB / SQLite / Hive', 'level': 0.80, 'cat': 'Database'},
        {'name': 'Unit Testing / Design Patterns', 'level': 0.75, 'cat': 'Quality'},
      ];

  // ── Experience (complete & accurate from resume) ─────────────────────────
  List<Map<String, dynamic>> get experience => [
        {
          'company': '3dthinks',
          'role': 'App Developer (Flutter)',
          'period': 'Contract',
          'location': 'Remote',
          'highlights': [
            'Built TalX — a full messenger app with accessibility tools designed for every type of user.',
          ],
          'projects': ['TalX'],
          'color': const Color(0xFF14B8A6),
        },
        {
          'company': 'IO Media',
          'role': 'Senior Flutter Developer',
          'period': 'Nov 2023 – Present',
          'location': 'UK (Remote)',
          'highlights': [
            'Delivered Tune Your Mind (TYM) — meditation app with live YouTube channel, podcasting, 21-day premium plans, sleep & diverse meditation categories. Leveraged GetX for state management.',
            'Built Decenter.IO — Flutter desktop app empowering users to manage their own data and build personal AI models without subscriptions or censorship.',
          ],
          'projects': ['Tune Your Mind (TYM)', 'Decenter.IO Desktop'],
          'color': const Color(0xFF3B82F6),
        },
        {
          'company': 'Magnatec Systems (ArabSea)',
          'role': 'Senior Flutter Developer',
          'period': 'Feb 2022 – Dec 2023',
          'location': 'Remote',
          'highlights': [
            'Managed full code lifecycle (push, pull, merge) and implemented business logic.',
            'Integrated payment methods, Bluetooth printers, and deployed to iOS & Android.',
            'Utilised advanced state management including GetX across all projects.',
            'Led Scribes POS, Scribes Kitchen (iPad kitchen management), and SMACC POS.',
          ],
          'projects': ['Scribes POS', 'Scribes Kitchen', 'SMACC POS'],
          'color': const Color(0xFF8B5CF6),
        },
        {
          'company': 'AGE Soft',
          'role': 'Senior Flutter Developer',
          'period': 'Feb 2020 – Feb 2022',
          'location': 'Pakistan',
          'highlights': [
            'Sole Flutter developer — owned entire mobile stack end-to-end.',
            'Developed and maintained AGE ERP including a private iOS distribution.',
            'Spearheaded AGE Ecommerce Customer App with installment tracking, payment gateways & push notifications.',
          ],
          'projects': ['AGE ERP', 'AGE Ecommerce', 'Customer App'],
          'color': const Color(0xFFF59E0B),
        },
        {
          'company': 'Gourmet (GICOH)',
          'role': 'Flutter / Android Developer',
          'period': 'Mar 2018 – Feb 2020',
          'location': 'Lahore, PK',
          'highlights': [
            'Led Android and Flutter development in a team of 3–4 developers.',
            'Built GSSM for nationwide beverages field operations — attendance, cash handling, inventory, Urdu/English, Google Maps routes like Uber for multiple shop destinations.',
            'Built GSSM 2.0 with live salesman tracking, dashboards, and target achievement metrics.',
            'Built G-RMS (Retail Management System) for Gourmet Bakeries — audits, inventory, field work.',
            'Developed G-Loyalty, Gourmet Foods e-commerce, G-ERP approval modules, Gourmet Restaurant.',
          ],
          'projects': ['GSSM', 'GSSM 2.0', 'G-RMS', 'G-Loyalty', 'Gourmet Foods', 'G-ERP'],
          'color': const Color(0xFFF97316),
        },
        {
          'company': 'BrainPlow',
          'role': 'Android Developer',
          'period': 'Mar 2017 – Mar 2018',
          'location': 'Lahore, PK',
          'highlights': [
            'Part of a 15-member development team.',
            'Developed SHOPnROAR — price comparison shopping app across top stores.',
            'Built Dhaar.pk — e-commerce buying & selling platform.',
            'Created InfluExspertAI & MarketOgre — influencer marketing platforms.',
            'Built ParkinsonAI — disease detection using device sensors.',
            'Built OutbreakAI — disease trend mapping; highly relevant during COVID-19.',
          ],
          'projects': ['SHOPnROAR', 'Dhaar.pk', 'InfluExspertAI', 'ParkinsonAI', 'OutbreakAI'],
          'color': const Color(0xFF22C55E),
        },
      ];
}
