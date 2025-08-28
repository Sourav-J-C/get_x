import 'package:get/get.dart';

class CounterController extends GetxController {
  // int count = 100;
  var count = 0.obs;
  void increment() {
    count++;
    print(count);
    update();
  }
}
