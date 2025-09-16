import 'package:get/get.dart';
import 'package:testnew/routes/appRoutes.dart';

class Splashcontroller extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigatetohome();
  }

  void _navigatetohome() {
    Future.delayed(Duration(seconds: 5), () {
      // Increased from 3 to 5 seconds
      Get.offAllNamed(AppRoutes.home);
    });
  }
}
