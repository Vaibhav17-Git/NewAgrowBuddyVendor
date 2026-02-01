import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/CommonWidgets/Common_Widgets/image_pickerView.dart';
import 'package:vendorui/Utils/image_picker_services.dart';

class MyShopController extends GetxController {
  // 1. Progress & Navigation Management
  var currentStep = 0.obs; 
  var profileCompletion = 20.obs; 
  var shopImage = Rxn<File>(); 
  final PageController pageController = PageController(); 

  // 2. Form Controllers
  // Page 1: Basic Info
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  // Page 2: Business Info
  final shopNameController = TextEditingController();
  final vendorTypeController = TextEditingController();
  final shopAddressController = TextEditingController();
  final shopDescriptionController = TextEditingController();
  final workingHoursController = TextEditingController();

  // Page 3: Address Info
  final ownerAddressController = TextEditingController();
  final countryController = TextEditingController(); // Navin add kela
  final pincodeController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();

  // Page 4: Banking Info
  final accHolderNameController = TextEditingController();
  final accNumberController = TextEditingController();
  final confirmAccNumberController = TextEditingController(); // UI pramane add kela
  final ifscController = TextEditingController();
  final bankNameController = TextEditingController();
  final upiNumberController = TextEditingController();

  // 3. Image Selection Logic
  void selectShopImage() {
    ImagePickerHelper.showOptions((source) async {
      File? image = await ImagePickerService.pickImage(source);
      if (image != null) {
        shopImage.value = image;
      }
    });
  }

  // 4. Navigation Logic
  void nextStep() {
    if (currentStep.value < 4) {
      currentStep.value++;
      profileCompletion.value = (currentStep.value + 1) * 20; 
      
      pageController.nextPage(
        duration: const Duration(milliseconds: 300), 
        curve: Curves.easeIn
      );
    } else {
      Get.snackbar(
        "Abhinandan!", "Tumchi Profile 100% Complete jhali aahe!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white
      );
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
      profileCompletion.value = (currentStep.value + 1) * 20;
      
      pageController.previousPage(
        duration: const Duration(milliseconds: 300), 
        curve: Curves.easeOut
      );
    }
  }

  @override
  void onClose() {
    // Sarv controllers dispose karne garjeche aahe
    pageController.dispose();
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    shopNameController.dispose();
    vendorTypeController.dispose();
    shopAddressController.dispose();
    shopDescriptionController.dispose();
    workingHoursController.dispose();
    ownerAddressController.dispose();
    countryController.dispose();
    pincodeController.dispose();
    cityController.dispose();
    stateController.dispose();
    accHolderNameController.dispose();
    accNumberController.dispose();
    confirmAccNumberController.dispose();
    ifscController.dispose();
    bankNameController.dispose();
    upiNumberController.dispose();
    super.onClose();
  }
} 