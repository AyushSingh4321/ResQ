import 'package:get/get.dart';
import 'package:testnew/modules/home/controller/homeController.dart';

class Homebinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
  }
}
