import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/Models/Products/products_model.dart';

class InventoryController extends GetxController {
  var selectedCategory = "All".obs;
  var inventoryList = <ProductModel>[].obs;

  // Form Controllers
  final nameController = TextEditingController();
  final detailsController = TextEditingController();
  final actualPriceController = TextEditingController();
  final offerPriceController = TextEditingController();
  final weightController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // Demo Data
    inventoryList.add(ProductModel(id: '1', name: 'Fresh Potatoes', details: 'Organic Fresh', image: 'assets/potato.png', actualPrice: '100', offerPrice: '80', weight: '1kg', category: 'Vegetables'));
  }

  List<ProductModel> get filteredList => selectedCategory.value == "All" 
      ? inventoryList 
      : inventoryList.where((p) => p.category == selectedCategory.value).toList();

  void prepareEdit(ProductModel product) {
    nameController.text = product.name;
    detailsController.text = product.details;
    actualPriceController.text = product.actualPrice;
    offerPriceController.text = product.offerPrice;
    weightController.text = product.weight;
  }
}