import 'package:flutter/material.dart';

class ProjectModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String imagePath;
  final List<String> tags;
  final Color accentColor;
  final String year;
  final String? playStoreUrl;
  final String? appStoreUrl;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.imagePath,
    required this.tags,
    required this.accentColor,
    required this.year,
    this.playStoreUrl,
    this.appStoreUrl,
  });
}

class ProjectData {
  static const List<ProjectModel> all = [
    ProjectModel(
      id: 'age_erp',
      title: 'AGE ERP',
      description:
          'Enterprise Resource Planning app with GPS-based field attendance, cash collection, customer information, route planning, daily reports, and comprehensive field operations management. Full iOS distribution also available (private).',
      category: 'ERP & Enterprise',
      imagePath: 'assets/images/age_erp.png',
      tags: ['Flutter', 'GetX', 'Google Maps', 'iOS', 'Android', 'GPS', 'Reports'],
      accentColor: Color(0xFFEF4444),
      year: '2020–2022',
    ),
    ProjectModel(
      id: 'flipifly',
      title: 'Flipifly',
      description:
          'Social travel platform to plan, save & travel together. Discover trips, build savings goals, connect with like-minded explorers, and share unforgettable memories globally.',
      category: 'Travel & Social',
      imagePath: 'assets/images/flipifly.png',
      tags: ['Flutter', 'Social', 'Travel', 'Firebase', 'GetX'],
      accentColor: Color(0xFF8B5CF6),
      year: '2023',
    ),
    ProjectModel(
      id: 'gnn',
      title: 'GNN News App',
      description:
          'Full-featured news app for GNN Pakistan with Urdu & English support, categorised blogs, live TV streaming, push notifications and content personalisation. Keeps millions updated anytime.',
      category: 'Media & News',
      imagePath: 'assets/images/gnn.png',
      tags: ['Flutter', 'Live Streaming', 'News', 'Urdu', 'FCM', 'Agora'],
      accentColor: Color(0xFFF97316),
      year: '2022',
    ),
    ProjectModel(
      id: 'hello_doctor',
      title: 'EFUmHealth',
      description:
          'Comprehensive digital health companion with digital appointments, detailed doctor profiles, electronic medical records, video conferencing, wellness YouTube content, fitness features, labs & diagnostics, and online medicine delivery. iOS available.',
      category: 'Healthcare',
      imagePath: 'assets/images/hello_doctor.png',
      tags: ['Flutter', 'Telemedicine', 'Video Call', 'Labs', 'iOS', 'Firebase'],
      accentColor: Color(0xFF14B8A6),
      year: '2022',
    ),
    ProjectModel(
      id: 'talx',
      title: 'TalX',
      description:
      'Inclusive messenger application with accessibility-focused communication tools, enabling seamless text and face-to-face interaction for everyone, including people with aphasia and other communication challenges.',
      category: 'Accessibility Messenger',
      imagePath: 'assets/images/talx.png',
      tags: ['Flutter', 'Accessibility', 'Messenger', 'Communication', 'Aphasia', 'GetX'],
      accentColor: Color(0xFF0595D3),
      year: '2025',
    ),
    ProjectModel(
      id: 'foxhills',
      title: 'Fox Hills',
      description:
      'Real estate application for discovering, exploring, and managing property listings with virtual tours, smart search filters, and direct agent connectivity.',
      category: 'Real Estate',
      imagePath: 'assets/images/foxhills.png',
      tags: ['Flutter', 'Real Estate', 'Property', 'Maps', 'Virtual Tours', 'GetX'],
      accentColor: Color(0xFFF59E0B),
      year: '2024',
    ),
    ProjectModel(
      id: 'puhanch',
      title: 'Puhanch.com',
      description:
          'B2B Energy Marketplace connecting retailers & bulk buyers with wholesalers, distributors and manufacturers. Features nearby store discovery, discounts, energy sector news, product showcases, and a powerful B2B ecosystem for Pakistan\'s petroleum sector.',
      category: 'B2B Marketplace',
      imagePath: 'assets/images/puhanch.png',
      tags: ['Flutter', 'B2B', 'Marketplace', 'Energy', 'Maps', 'GetX'],
      accentColor: Color(0xFF3B82F6),
      year: '2022',
    ),
    ProjectModel(
      id: 'pulse_ai',
      title: 'Pulse AI',
      description:
          'Smart health app syncing with Apple Watch to display all vital health indicators in one dashboard. AI medical assistant, HRV tracking, stress & energy levels, cardiovascular risk assessment, and medication reminders.',
      category: 'AI & Health',
      imagePath: 'assets/images/pulse_ai.png',
      tags: ['Flutter', 'AI', 'Apple Watch', 'HealthKit', 'iOS', 'Reminders'],
      accentColor: Color(0xFF7C3AED),
      year: '2023',
    ),
    ProjectModel(
      id: 'yivster',
      title: 'Yivster',
      description:
          'Video search engine aggregating content from its own platform and third-party sources. Features trending videos, music, sports categories, personal library management, and video uploading — like a multi-source streaming hub.',
      category: 'Video & Media',
      imagePath: 'assets/images/yivster.png',
      tags: ['Flutter', 'Video', 'Search', 'Streaming', 'Upload'],
      accentColor: Color(0xFFA855F7),
      year: '2022',
    ),
    ProjectModel(
      id: 'scribes',
      title: 'Scribes POS',
      description:
          'Comprehensive POS solution transforming Android/iOS devices into full point-of-sale systems. Unlimited inventory, barcode scanning, multiple product categories, sales reports, payment integrations, and companion kitchen management app.',
      category: 'POS & Retail',
      imagePath: 'assets/images/scribes.png',
      tags: ['Flutter', 'GetX', 'POS', 'Inventory', 'Barcode', 'iOS'],
      accentColor: Color(0xFFF59E0B),
      year: '2022–2023',
    ),
    ProjectModel(
      id: 'markay',
      title: 'Markay',
      description:
          'Real estate rental platform enabling owners to list farmhouses and chalets for daily rent. Renters discover, filter and book serene countryside getaways via location-based search, photo galleries, and booking management.',
      category: 'Real Estate',
      imagePath: 'assets/images/markay.png',
      tags: ['Flutter', 'Real Estate', 'Booking', 'Maps', 'GetX'],
      accentColor: Color(0xFF22C55E),
      year: '2023',
    ),
    ProjectModel(
      id: 'ava_kiosk',
      title: 'Ava Kiosk',
      description:
          'IoT medical app integrated with Ava Kiosk hardware to measure blood pressure, weight, height, temperature, oxygen level and BMI. Features health questionnaires, AI health score, and live video consultations with doctors. Embedded in physical kiosk machines.',
      category: 'IoT & Medical',
      imagePath: 'assets/images/ava_kiosk.png',
      tags: ['Flutter', 'IoT', 'Hardware', 'Medical', 'Video Call', 'AI'],
      accentColor: Color(0xFFEC4899),
      year: '2023',
    ),
    ProjectModel(
      id: 'prayer_242',
      title: 'Prayer 242',
      description:
          'Church community app with live streaming, gallery, offline videos, previous lecture recordings, donation features, Sunday messages with Bible verses. Built for a faith community.',
      category: 'Community',
      imagePath: 'assets/images/prayer_242.png',
      tags: ['Flutter', 'Live Stream', 'Church', 'Community', 'Donations'],
      accentColor: Color(0xFF6366F1),
      year: '2023',
    ),
  ];

  static List<String> get categories =>
      ['All', ...{...all.map((p) => p.category)}];
}
