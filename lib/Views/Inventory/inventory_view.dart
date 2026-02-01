import 'package:flutter/material.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';
import 'package:vendorui/Views/Inventory/inventory_card.dart';

class InventoryView extends StatelessWidget {
  const InventoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = PhoneResponsive(context);

    // Sample List of Products
    final List<Map<String, dynamic>> productList = [
      {
        "name": "Farm Fresh Potatoes", "description": "Organic Fresh", 
        "actual_price": "100", "offer_price": "80", "diff_price": "20",
        "qty": "1kg", "is_stock": true, "image": "" 
      },
      {
        "name": "Sweet Pineapple", "description": "King of Fruits", 
        "actual_price": "150", "offer_price": "120", "diff_price": "30",
        "qty": "1 Unit", "is_stock": false, "image": ""
      },
      // ... baki products add kara
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text("Inventory", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
      ),
      // Button la FloatingActionButton mhanun vaparlyamule to Navbar chya var rahel
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 70), // Navbar chi unchi sodun var dakhvnyathi
        child: Container(
          width: double.infinity,
          height: 55,
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2EB85C), // Green color
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 4,
            ),
            child: const Text(
              "Add Product", 
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // 1. Categories Row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Row(
              children: [
                _categoryChip("All", true),
                _categoryChip("Vegetables", false),
                _categoryChip("Fruits", false),
                _categoryChip("Sprouts", false),
              ],
            ),
          ),

          // 2. GridView of Product Cards
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 150), // Bottom padding jasta diliye jyamule button card la hide karnar nahi
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, 
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.65, 
              ),
              itemCount: productList.length,
              itemBuilder: (context, index) {
                return ProductCard(product: productList[index], responsive: responsive);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
        border: isSelected ? Border.all(color: Colors.green, width: 2) : null,
      ),
      child: Text(label, style: TextStyle(color: isSelected ? Colors.black : Colors.black54, fontWeight: FontWeight.bold)),
    );
  }
}