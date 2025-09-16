import 'package:get/get.dart';
import '../controller/splashController.dart';

class Splashbinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => Splashcontroller());
  }
}