import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:vendorui/Cores/Themes/app_colors.dart';

class HomeCarousel extends StatelessWidget {
  const HomeCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    // Demo Offers List
    final List<Map<String, String>> offers = [
      {
        "title": "35% off All Dairy Products",
        "sub": "Stock up on your favorites this week only.",
        "img": "assets/dairy.png" // Tumchi image path taka
      },
      {
        "title": "Fresh Veggies 20% Off",
        "sub": "Get farm fresh vegetables at best price.",
        "img": "assets/veggies.png"
      },
    ];

    return CarouselSlider(
      options: CarouselOptions(
        height: 180.0,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.92,
        aspectRatio: 16 / 9,
        autoPlayCurve: Curves.fastOutSlowIn,
        enableInfiniteScroll: true,
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
      ),
      items: offers.map((offer) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                // Premium Green Gradient tumchya image pramane
                gradient: const LinearGradient(
                  colors: [AppColors.primaryGreen, Color(0xFF429321)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    // Text Content
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            offer['title']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            offer['sub']!,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Image/Icon (Optional)
                    const Expanded(
                      flex: 1,
                      child: Icon(Icons.shopping_basket_outlined, 
                        size: 60, color: Colors.white24),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}