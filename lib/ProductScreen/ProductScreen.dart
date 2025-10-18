import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qykcart_shopowner/HomeScreen/Services/HomeController.dart';
import 'package:qykcart_shopowner/ProductScreen/CreateProductScreen.dart';
import 'package:qykcart_shopowner/ProductScreen/ProductDetailScreen.dart';
import 'package:qykcart_shopowner/ProductScreen/Models/ProductModel.dart';
import 'package:qykcart_shopowner/ProductScreen/Service/ProductController.dart';

import 'package:qykcart_shopowner/Src/AppColors.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({Key? key}) : super(key: key);

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final ProductController productController = Get.put(ProductController());
  final HomeController homeController = Get.find<HomeController>();
  final TextEditingController _searchController = TextEditingController();
  
  // Worker for listening to shop changes
  Worker? _shopChangeWorker;
  
  String selectedCategory = "All";
  
  final List<String> categories = [
    "All",
    "Electronics", 
    "Clothing",
    "Shoes",
    "Home",
  ];

  @override
  void initState() {
    super.initState();
    
    // Initial load if shop is already selected
    if (homeController.selectedShop != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        productController.getProductsByShop(homeController.selectedShopId);
      });
    }
    
    // Listen to shop changes and reload products
    _shopChangeWorker = ever(homeController.selectedShopObservable, (shop) {
      if (shop != null) {
        productController.getProductsByShop(shop.id);
      }
    });
    
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    productController.searchQuery.value = _searchController.text;
  }

  @override
  void dispose() {
    // Dispose worker to prevent memory leaks
    _shopChangeWorker?.dispose();
    
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  List<ProductModel> get filteredProducts {
    List<ProductModel> products = productController.products;
    
    if (selectedCategory != "All") {
      products = products.where((product) => 
        product.category.name.toLowerCase() == selectedCategory.toLowerCase()
      ).toList();
    }
    
    if (productController.searchQuery.value.isNotEmpty) {
      products = products.where((product) => 
        product.productName.toLowerCase().contains(
          productController.searchQuery.value.toLowerCase()
        )
      ).toList();
    }
    
    return products;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: _buildAppBar(),
      body: Obx(() {
        // Show message if no shop is selected
        if (homeController.selectedShop == null) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.store_outlined, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'No Shop Selected',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Please select a shop to view products',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        }
        
        return Column(
          children: [
            _buildSearchSection(),
            _buildFilterChips(),
            Expanded(child: _buildProductsGrid(context)),
          ],
        );
      }),
      floatingActionButton: _buildFloatingActionButton(context),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.primary,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Obx(() => Text(
        'Products - ${homeController.selectedShopName}',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      )),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh, color: Colors.white),
          onPressed: () {
            if (homeController.selectedShop != null) {
              productController.getProductsByShop(homeController.selectedShopId);
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.filter_list, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildSearchSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search products...',
          hintStyle: TextStyle(color: Colors.grey[500]),
          prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
          suffixIcon: IconButton(
            icon: Icon(Icons.clear, color: Colors.grey[400]),
            onPressed: () {
              _searchController.clear();
              productController.searchQuery.value = '';
            },
          ),
          filled: true,
          fillColor: Colors.grey[50],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.primary, width: 1),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: categories.map((category) {
            final isSelected = category == selectedCategory;
            return Container(
              margin: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(category),
                selected: isSelected,
                onSelected: (_) {
                  setState(() {
                    selectedCategory = category;
                  });
                },
                backgroundColor: Colors.grey[100],
                selectedColor: AppColors.primary.withOpacity(0.1),
                checkmarkColor: AppColors.primary,
                labelStyle: TextStyle(
                  color: isSelected ? AppColors.primary : Colors.grey[700],
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  fontSize: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    width: 1,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildProductsGrid(BuildContext context) {
    return Obx(() {
      if (productController.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      if (productController.error.value.isNotEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 16),
              Text(
                'Error: ${productController.error.value}',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  if (homeController.selectedShop != null) {
                    productController.getProductsByShop(homeController.selectedShopId);
                  }
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      final products = filteredProducts;

      if (products.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 16),
              Text(
                'No products found',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Add your first product to get started',
                style: TextStyle(color: Colors.grey[500]),
              ),
            ],
          ),
        );
      }

      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.88,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return _buildCompactProductCard(product, context);
        },
      );
    });
  }

  Widget _buildCompactProductCard(ProductModel product, BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailScreen(productId: product.id),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              height: 110,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: product.images.isNotEmpty 
                ? Image.network(
                    product.images.first,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) =>
                        const Icon(Icons.image_not_supported, size: 40),
                  )
                : product.image.isNotEmpty
                  ? Image.network(
                      product.image,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) =>
                          const Icon(Icons.image_not_supported, size: 40),
                    )
                  : const Icon(Icons.image_not_supported, size: 40),
            ),

            // Product Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Name + Quantity Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product.productName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 12),
                          ),
                        ),
                        Row(
                          children: [
                            _qtyButton(
                              Icons.remove,
                              Colors.grey,
                              () => _updateStock(product, product.stockQuantity - 1),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "${product.stockQuantity}",
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(width: 6),
                            _qtyButton(
                              Icons.add,
                              AppColors.primary,
                              () => _updateStock(product, product.stockQuantity + 1),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    // Category
                    Text(
                      product.category.name,
                      style: TextStyle(fontSize: 9, color: Colors.grey[600]),
                    ),

                    const SizedBox(height: 4),

                    // Prices
                    Row(
                      children: [
                        if (product.isOnSale)
                          Text(
                            "₹${product.salePrice.toStringAsFixed(0)}",
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        const SizedBox(width: 6),
                        Text(
                          "₹${product.finalPrice.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    // Status + Stock
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: product.isActive 
                              ? Colors.green[100] 
                              : Colors.red[100],
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            product.isActive ? "Active" : "Inactive",
                            style: TextStyle(
                              fontSize: 10,
                              color: product.isActive 
                                ? Colors.green 
                                : Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          product.stockStatus,
                          style: TextStyle(
                            fontSize: 10,
                            color: product.stockQuantity > 0 
                              ? Colors.black87 
                              : Colors.red,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _updateStock(ProductModel product, int newQuantity) {
    if (newQuantity >= 0) {
      productController.updateStock(product.id, newQuantity);
    }
  }

  /// Small quantity button
  Widget _qtyButton(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 22,
        width: 22,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }

  Widget _buildFloatingActionButton(BuildContext context) {
    return Obx(() => FloatingActionButton(
      onPressed: homeController.selectedShop != null ? () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CreateProductScreen(shopId: homeController.selectedShopId),
          ),
        );
        
        if (result == true) {
          productController.getProductsByShop(homeController.selectedShopId);
        }
      } : null,
      backgroundColor: homeController.selectedShop != null 
          ? AppColors.primary 
          : Colors.grey,
      foregroundColor: Colors.white,
      child: const Icon(Icons.add),
    ));
  }
}
