import 'package:flutter/material.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class OfferCard extends StatelessWidget {
  final Map<String, dynamic> offer;
  final PhoneResponsive responsive;

  const OfferCard({super.key, required this.offer, required this.responsive});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          // 1. Golden Banner Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFFD4AF37), Color(0xFFFFD700)]),
              borderRadius: BorderRadius.vertical(top: Radius.circular(19)),
            ),
            child: Row(
              children: [
                const Icon(Icons.stars_rounded, color: Colors.black, size: 20),
                const SizedBox(width: 10),
                CommonText(text: "Offer for your customer", sizeType: TextSize.extraSmall, responsive: responsive, fontWeight: FontWeight.bold),
                const Spacer(),
                Transform.scale(
                  scale: 0.7,
                  child: Switch(value: offer['is_active'] ?? true, onChanged: (v) {}, activeColor: Colors.green),
                ),
              ],
            ),
          ),

          // 2. Unlock Condition
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(Icons.lock_outline, size: 18, color: Colors.black),
                    const SizedBox(width: 8),
                    Expanded(
                      child: CommonText(text: "Buy for ₹${offer['unlock_price']} more to unlock a special price", 
                        sizeType: TextSize.extraSmall, responsive: responsive, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // 3. Product Details Row
                Row(
                  children: [
                    Container(
                      height: 70, width: 70,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade200),
                        borderRadius: BorderRadius.circular(12),
                        image: offer['image'].isNotEmpty 
                          ? DecorationImage(image: NetworkImage(offer['image']), fit: BoxFit.cover) 
                          : null,
                      ),
                      child: offer['image'].isEmpty ? const Icon(Icons.image, color: Colors.grey) : null,
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(text: offer['name'], sizeType: TextSize.body, responsive: responsive, fontWeight: FontWeight.bold),
                          CommonText(text: offer['description'], sizeType: TextSize.extraSmall, responsive: responsive, color: Colors.grey),
                          CommonText(text: offer['qty'], sizeType: TextSize.extraSmall, responsive: responsive, color: Colors.grey),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("₹${offer['actual_price']}", style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey, fontSize: 12)),
                        Text("₹${offer['offer_price']}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 20),

                // 4. Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                        child: const Text("Edit", style: TextStyle(color: Colors.black)),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade50, elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: const Text("Delete", style: TextStyle(color: Colors.red)),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}