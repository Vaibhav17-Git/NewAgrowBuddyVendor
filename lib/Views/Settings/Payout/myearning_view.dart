import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vendorui/CommonWidgets/custom_text.dart';
import 'package:vendorui/Utils/app_textenum.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class MyEarningsView extends StatefulWidget {
  const MyEarningsView({super.key});

  @override
  State<MyEarningsView> createState() => _MyEarningsViewState();
}

class _MyEarningsViewState extends State<MyEarningsView> {
  // Toggle switch sathi state
  bool isWeeklyPayout = true;

  @override
  Widget build(BuildContext context) {
    final responsive = PhoneResponsive(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text("My Earnings", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: Container(
        // Background image decoration
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/veg_bg.png"), // Tumchi image path dya
            alignment: Alignment.bottomCenter,
            fit: BoxFit.contain,
          ),
        ),
        child: Column(
          children: [
            // 1. Toggle Switch (Weekly vs Order Payout)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Container(
                height: 50,
                decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(25)),
                child: Row(
                  children: [
                    _buildToggleTab("Weekly Payout", isWeeklyPayout),
                    _buildToggleTab("Order Payout", !isWeeklyPayout),
                  ],
                ),
              ),
            ),

            // 2. Date Selector
            _buildDateSelector(responsive),

            // 3. Conditional Content List
            Expanded(
              child: isWeeklyPayout 
                ? _buildWeeklyPayoutList(responsive) 
                : _buildOrderPayoutList(responsive),
            ),
          ],
        ),
      ),
    );
  }

  // --- UI COMPONENTS ---

  Widget _buildToggleTab(String label, bool isSelected) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => isWeeklyPayout = (label == "Weekly Payout")),
        child: Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)] : null,
          ),
          child: Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isSelected ? Colors.black : Colors.grey)),
        ),
      ),
    );
  }

  Widget _buildDateSelector(PhoneResponsive responsive) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.5),
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Date", style: TextStyle(fontSize: 10, color: Colors.grey)),
                CommonText(text: "Nov 1 - Nov 31", sizeType: TextSize.extraSmall, responsive: responsive, fontWeight: FontWeight.bold),
              ],
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }

  // --- WEEKLY PAYOUT LIST (image_5d32a3.jpg pramane) ---
  Widget _buildWeeklyPayoutList(PhoneResponsive responsive) {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: 2,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.storefront, color: Colors.black),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(text: "Weekly Payout", sizeType: TextSize.extraSmall, responsive: responsive, fontWeight: FontWeight.bold),
                    Text("Nov 1, 2025", style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              const Text("+ ₹2,050.00", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            ],
          ),
        );
      },
    );
  }

  // --- ORDER PAYOUT LIST (image_5d327e.jpg pramane) ---
  Widget _buildOrderPayoutList(PhoneResponsive responsive) {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: 1,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Order Id: 123456", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Text("Time: 22/12/25 - 03:10 PM", style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Image.network("https://pngimg.com/uploads/tomato/tomato_PNG12592.png", height: 50, width: 50),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Fresh Tomatoes", style: TextStyle(fontWeight: FontWeight.bold)),
                          const Text("per kg", style: TextStyle(fontSize: 10, color: Colors.grey)),
                          const Text("Organic farm fresh", style: TextStyle(fontSize: 11, color: Colors.grey)),
                        ],
                      ),
                    ),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("₹ 80", style: TextStyle(fontWeight: FontWeight.bold)),
                        Icon(Icons.keyboard_arrow_down),
                      ],
                    )
                  ],
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text.rich(TextSpan(children: [
                      TextSpan(text: "Credited ", style: TextStyle(fontSize: 12)),
                      TextSpan(text: "+80", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                    ])),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(10)),
                      child: const Row(
                        children: [
                          Icon(Icons.star, color: Colors.white, size: 10),
                          SizedBox(width: 4),
                          Text("4.8", style: TextStyle(color: Colors.white, fontSize: 10)),
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}