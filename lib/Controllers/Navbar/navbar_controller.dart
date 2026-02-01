import 'package:get/get.dart';

class NavbarController extends GetxController {
  // Konti screen active aahe he tharvnyasathi
  var currentIndex = 0.obs;

  // Index badalnyasathi function
  void changeIndex(int index) {
    currentIndex.value = index;
  }
}