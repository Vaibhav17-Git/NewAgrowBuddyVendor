import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VendorType extends StatefulWidget {
  const VendorType({super.key});

  @override
  State<VendorType> createState() => _VendorTypeState();
}

class _VendorTypeState extends State<VendorType> {
  int selectedIndex = -1;
  //final storage = GetStorage();

  final List<Map<String, String>> vendorTypes = [
    {
      'img': 'assets/vendor/image.png',
      'name': 'Vegetable Merchant',
      'vendorType': 'VEGETABLE',
    },
    {
      'img': 'assets/vendor/image copy.png',
      'name': 'Seafood & Meat',
      'vendorType': 'SEAFOODMEAT',
    },
    {
      'img': 'assets/vendor/image copy 2.png',
      'name': 'Dairy Merchant',
      'vendorType': 'DAIRY',
    },
    {
      'img': 'assets/vendor/image copy 3.png',
      'name': 'Woman Empowerment',
      'vendorType': 'WOMEN',
    },
    {
      'img': 'assets/vendor/image copy 3.png',
      'name': 'Agri Vendor',
      'vendorType': 'AGRI',
    },
  ];
  //final reg = Get.find<ApiRegisterController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              // --- Header Section ---
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  SizedBox(width: 40),
                  const Text(
                    'Choose Vendor Type',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E3E2E),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Select the category that best describes your business.',
                style: TextStyle(fontSize: 15, color: Colors.grey, height: 1.4),
              ),
              const SizedBox(height: 30),

              // --- Selection List ---
              Expanded(
                child: ListView.separated(
                  itemCount: vendorTypes.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    bool isSelected = index == selectedIndex;
                    return GestureDetector(
                      onTap: () {
                        // setState(() {
                        //   selectedIndex = index;
                        //   // storage.write(
                        //   //   'vendorType',
                        //   //   vendorTypes[index]['vendorType']!,
                        //   // );
                        //   reg.vendorType.value =
                        //       vendorTypes[index]['vendorType']!;
                        //   log('Selected: ${reg.vendorType.value}');
                        // });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.green.withOpacity(0.05)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? Colors.green
                                : Colors.grey.shade200,
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // Icon/Image Section
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.green.withOpacity(0.1)
                                    : Colors.grey.shade50,
                                shape: BoxShape.circle,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(25),
                                child: Image.asset(
                                  vendorTypes[index]['img']!,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(
                                        Icons.storefront,
                                        color: Colors.green,
                                      ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            // Text Section
                            Expanded(
                              child: Text(
                                vendorTypes[index]['name']!,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? Colors.green.shade900
                                      : Colors.black87,
                                ),
                              ),
                            ),
                            // Selection Indicator
                            Icon(
                              isSelected
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color: isSelected
                                  ? Colors.green
                                  : Colors.grey.shade300,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // --- Footer Section ---
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: (){
                    
                  },
                  // selectedIndex != -1
                  //     ? () => Get.toNamed(Routes.profileInfo)
                  //     : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account? "),
                  GestureDetector(
                    onTap: () => log("Go to Login"),
                    child: const Text(
                      "Login Here",
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}