import 'package:flutter/material.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';
import 'package:vendorui/Views/Offers/offerCard.dart';

class MyOffersView extends StatelessWidget {
  const MyOffersView({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = PhoneResponsive(context);

    // Sample Data
    final List<Map<String, dynamic>> offerList = [
      {
        "name": "Fresh Potatoes", "description": "Organic, farm fresh", 
        "qty": "500g", "actual_price": "100", "offer_price": "60", 
        "unlock_price": "199", "is_active": true, "image": ""
      },
      // Ajun offers add kara list check karnyathi
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text("My Offers", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent, 
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
      ),
      
      // --- FIX: Button la FloatingActionButton madhe shift kela aahe ---
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        height: 55,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 80), // Navbar sathi vertical margin dila aahe
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2EB85C), // Green color
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 5,
          ),
          child: const Text("Create New Offer", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        ),
      ),

      body: Column(
        children: [
          // 1. View Toggle Tabs
          Padding(
            padding: const EdgeInsets.all(15),
            child: Container(
              height: 50,
              decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(15)),
              child: Row(
                children: [
                  _buildTab("My Offers", true),
                  _buildTab("Customer View", false),
                ],
              ),
            ),
          ),

          // 2. Offer List (Bottom padding diliye jyamule button card la overlap karnar nahi)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 150), // 150 padding sticky button sathi
              itemCount: offerList.length,
              itemBuilder: (context, index) => OfferCard(offer: offerList[index], responsive: responsive),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label, bool isSelected) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isSelected ? Colors.black : Colors.grey)),
      ),
    );
  }
}