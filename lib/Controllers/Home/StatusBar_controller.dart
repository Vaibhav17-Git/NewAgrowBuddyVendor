import 'package:get/get.dart';

class StatusbarController extends GetxController {
  // 0: New, 1: In Progress, 2: Ready, 3: Out for Delivery
  var selectedTabIndex = 0.obs;

  void changeTab(int index) {
    selectedTabIndex.value = index;
  }
}