import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:qykcart_shopowner/Src/AppColors.dart';

// -------------------- PRODUCT DETAIL SCREEN --------------------
class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({Key? key, required String productId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Example static product data
    final product = {
      "name": "Sample Product",
      "category": "Electronics",
      "description": "High quality electronic product",
      "unit": "Piece",
      "stock": "25",
      "price": "₹2,499",
      "image":
          "https://via.placeholder.com/400x200.png?text=Product+Image",
      "status": "In Stock",
      "isActive": true,
    };

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Product Details"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.attach_money)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.inventory)),
          PopupMenuButton<String>(
            onSelected: (_) {},
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'edit', child: Text("Edit Product")),
              PopupMenuItem(value: 'toggle_status', child: Text("Toggle Status")),
              PopupMenuItem(value: 'duplicate', child: Text("Duplicate")),
              PopupMenuItem(
                value: 'delete',
                child: Text("Delete", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Product Image
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  "${product["image"]!}",
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => SizedBox(
                    height: 200,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.inventory_2_outlined,
                              size: 60, color: Colors.grey),
                          SizedBox(height: 12),
                          Text("No Image Available"),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Product Details
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name & Status
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                           "${product["name"]!}",
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Chip(
                          label: Text(
                            "${product["status"]!}",
                            style: TextStyle(
                                color: product["status"] == "In Stock"
                                    ? Colors.green
                                    : Colors.red),
                          ),
                          backgroundColor: (product["status"] == "In Stock"
                                  ? Colors.green
                                  : Colors.red)
                              .withOpacity(0.1),
                        )
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow("Category", "${product["category"]!}"),
                    _buildInfoRow("Description", "${product["description"]!}"),
                    _buildInfoRow("Unit", "${product["unit"]!}"),
                    _buildInfoRow("Stock", "${product["stock"]!}"),
                    _buildInfoRow("Price", "${product["price"]!}"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                child: const Text("Edit Product"),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      "${product["isActive"]!}" == "true" ? Colors.orange : Colors.green,
                ),
                child: Text("${product["isActive"]!}" == "true" ? "Deactivate" : "Activate"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(label)),
          Expanded(
              child: Text(value,
                  style: const TextStyle(fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}
