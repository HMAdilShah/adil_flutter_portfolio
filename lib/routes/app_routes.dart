import 'package:get/get.dart';
import '../views/home/home_screen.dart';
import '../views/projects/projects_screen.dart';
import '../views/about/about_screen.dart';
import '../views/contact/contact_screen.dart';
import '../views/app_shell.dart';

class AppRoutes {
  static const home = '/';
  static const projects = '/projects';
  static const about = '/about';
  static const contact = '/contact';

  static List<GetPage> pages = [
    GetPage(name: home, page: () => const AppShell(initialIndex: 0)),
    GetPage(name: projects, page: () => const AppShell(initialIndex: 1)),
    GetPage(name: about, page: () => const AppShell(initialIndex: 2)),
    GetPage(name: contact, page: () => const AppShell(initialIndex: 3)),
  ];
}
