import 'package:flutter/material.dart';
import 'package:vendorui/Utils/phoneResponsive.dart';

class ProductCard extends StatelessWidget {
  final Map<String, dynamic> product; 
  final PhoneResponsive responsive;

  const ProductCard({
    super.key, 
    required this.product, 
    required this.responsive
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget = product['image'] != null && product['image'].isNotEmpty
        ? Image.network(product['image'], fit: BoxFit.contain)
        : Icon(Icons.image_not_supported_outlined, size: 40, color: Colors.grey.shade400);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Image Section (Fixed Height for stability)
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                Center(child: Padding(padding: const EdgeInsets.all(8), child: imageWidget)),
                // In Stock Toggle
                Positioned(
                  top: 5, right: 5,
                  child: Column(
                    children: [
                      Transform.scale(
                        scale: 0.6,
                        child: Switch(
                          value: product['is_stock'] ?? true,
                          onChanged: (val) {},
                          activeColor: Colors.green,
                        ),
                      ),
                      Text(
                        product['is_stock'] ? "In Stock" : "Out of Stock",
                        style: TextStyle(
                          fontSize: 9, 
                          color: product['is_stock'] ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 2. Content Section
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Price Row
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(6)),
                        child: Text("₹${product['offer_price']}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      ),
                      const SizedBox(width: 4),
                      Text("₹${product['actual_price']}", style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey, fontSize: 10)),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text("₹${product['diff_price']} OFF", style: const TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                  
                  const Divider(height: 10, thickness: 0.5),
                  
                  // Product Name (Overflow handled)
                  Text(
                    product['name'] ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  
                  // Description
                  Text(
                    product['description'] ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey, fontSize: 10),
                  ),
                  
                  const Spacer(),

                  // Qty & Icons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(product['qty'] ?? "", style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          _buildActionIcon(Icons.edit_note_outlined),
                          const SizedBox(width: 4),
                          _buildActionIcon(Icons.delete_outline),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 5),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildActionIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(6)),
      child: Icon(icon, size: 18, color: Colors.black87),
    );
  }
}