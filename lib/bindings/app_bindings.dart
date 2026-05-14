import 'package:get/get.dart';
import '../controllers/portfolio_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<PortfolioController>(PortfolioController(), permanent: true);
  }
}
