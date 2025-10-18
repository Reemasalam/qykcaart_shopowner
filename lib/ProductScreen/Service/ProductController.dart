// product_controller.dart

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:qykcart_shopowner/ProductScreen/Models/ProductModel.dart';

class ProductController extends GetxController {
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final Rx<ProductModel?> selectedProduct = Rx<ProductModel?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isCreating = false.obs;
  final RxBool isUpdating = false.obs;
  final RxBool isDeleting = false.obs;
  final RxString error = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxBool isCategoriesLoading = false.obs;

  String baseUrl = 'http://145.223.19.248:3003/api/v1';

  Map<String, String> get headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  @override
  void onInit() {
    super.onInit();
  }

  Future<bool> createProduct(String shopId, Map<String, dynamic> productData) async {
    try {
      isCreating.value = true;
      error.value = '';
      final response = await http.post(
        Uri.parse('$baseUrl/products/shop/$shopId'),
        headers: headers,
        body: jsonEncode(productData),
      );
      final responseData = _safeDecode(response.body);
      if (response.statusCode == 201 || response.statusCode == 200) {
        if (responseData['data'] != null) {
          final newProduct = ProductModel.fromJson(responseData['data']);
          products.insert(0, newProduct);
        } else {
          await getProductsByShop(shopId);
        }
        Get.snackbar('Success', 'Product created successfully');
        return true;
      } else {
        error.value = (responseData['message'] ?? 'Failed to create product').toString();
        Get.snackbar('Error', error.value);
        return false;
      }
    } catch (e) {
      error.value = 'Network error: ${e.toString()}';
      Get.snackbar('Error', error.value);
      return false;
    } finally {
      isCreating.value = false;
    }
  }

  Future<void> getProductsByShop(String shopId) async {
    try {
      isLoading.value = true;
      error.value = '';
      final response = await http.get(
        Uri.parse('$baseUrl/products/shop/$shopId'),
        headers: headers,
      );
      final responseData = _safeDecode(response.body);
      if (response.statusCode == 200) {
        if (responseData['data'] != null) {
          final List<dynamic> productsJson = responseData['data'];
          products.value = productsJson
              .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
              .toList();
        } else {
          products.clear();
        }
      } else {
        error.value = (responseData['message'] ?? 'Failed to fetch products').toString();
        Get.snackbar('Error', error.value);
      }
    } catch (e) {
      error.value = 'Network error: ${e.toString()}';
      Get.snackbar('Error', error.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchProductDetail(String productId) async {
    try {
      isLoading.value = true;
      error.value = '';
      final response = await http.get(
        Uri.parse('$baseUrl/products/$productId'),
        headers: headers,
      );
      final responseData = _safeDecode(response.body);
      if (response.statusCode == 200) {
        if (responseData['data'] != null) {
          selectedProduct.value = ProductModel.fromJson(responseData['data']);
        } else {
          selectedProduct.value = null;
          error.value = 'Product not found';
        }
      } else {
        error.value = (responseData['message'] ?? 'Failed to fetch product details').toString();
        selectedProduct.value = null;
        Get.snackbar('Error', error.value);
      }
    } catch (e) {
      error.value = 'Network error: ${e.toString()}';
      selectedProduct.value = null;
      Get.snackbar('Error', error.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateProduct(String productId, Map<String, dynamic> productData) async {
    try {
      isUpdating.value = true;
      error.value = '';
      final response = await http.put(
        Uri.parse('$baseUrl/products/$productId'),
        headers: headers,
        body: jsonEncode(productData),
      );
      final responseData = _safeDecode(response.body);
      if (response.statusCode == 200) {
        if (responseData['data'] != null) {
          final updatedProduct = ProductModel.fromJson(responseData['data']);
          final index = products.indexWhere((p) => p.id == productId);
          if (index != -1) products[index] = updatedProduct;
          if (selectedProduct.value?.id == productId) {
            selectedProduct.value = updatedProduct;
          }
        }
        Get.snackbar('Success', 'Product updated successfully');
        return true;
      } else {
        error.value = (responseData['message'] ?? 'Failed to update product').toString();
        Get.snackbar('Error', error.value);
        return false;
      }
    } catch (e) {
      error.value = 'Network error: ${e.toString()}';
      Get.snackbar('Error', error.value);
      return false;
    } finally {
      isUpdating.value = false;
    }
  }

  Future<bool> updateStatus(String productId, String status) async {
    try {
      isUpdating.value = true;
      error.value = '';
      final response = await http.patch(
        Uri.parse('$baseUrl/products/$productId/status'),
        headers: headers,
        body: jsonEncode({'status': status}),
      );
      final responseData = _safeDecode(response.body);
      if (response.statusCode == 200) {
        if (responseData['data'] != null) {
          final updatedProduct = ProductModel.fromJson(responseData['data']);
          final index = products.indexWhere((p) => p.id == productId);
          if (index != -1) products[index] = updatedProduct;
          if (selectedProduct.value?.id == productId) {
            selectedProduct.value = updatedProduct;
          }
        }
        Get.snackbar('Success', 'Product status updated successfully');
        return true;
      } else {
        error.value = (responseData['message'] ?? 'Failed to update product status').toString();
        Get.snackbar('Error', error.value);
        return false;
      }
    } catch (e) {
      error.value = 'Network error: ${e.toString()}';
      Get.snackbar('Error', error.value);
      return false;
    } finally {
      isUpdating.value = false;
    }
  }

  Future<bool> updateStock(String productId, int stockQuantity) async {
    try {
      isUpdating.value = true;
      error.value = '';
      final response = await http.patch(
        Uri.parse('$baseUrl/products/$productId/stock'),
        headers: headers,
        body: jsonEncode({'stockQuantity': stockQuantity}),
      );
      final responseData = _safeDecode(response.body);
      if (response.statusCode == 200) {
        if (responseData['data'] != null) {
          final updatedProduct = ProductModel.fromJson(responseData['data']);
          final index = products.indexWhere((p) => p.id == productId);
          if (index != -1) products[index] = updatedProduct;
          if (selectedProduct.value?.id == productId) {
            selectedProduct.value = updatedProduct;
          }
        }
        Get.snackbar('Success', 'Stock updated successfully');
        return true;
      } else {
        error.value = (responseData['message'] ?? 'Failed to update stock').toString();
        Get.snackbar('Error', error.value);
        return false;
      }
    } catch (e) {
      error.value = 'Network error: ${e.toString()}';
      Get.snackbar('Error', error.value);
      return false;
    } finally {
      isUpdating.value = false;
    }
  }

  Future<bool> updatePrice(String productId, double salePrice, {double? discountPrice}) async {
    try {
      isUpdating.value = true;
      error.value = '';
      final Map<String, dynamic> priceData = {'salePrice': salePrice};
      if (discountPrice != null) priceData['discountPrice'] = discountPrice;

      final response = await http.patch(
        Uri.parse('$baseUrl/products/$productId/price'),
        headers: headers,
        body: jsonEncode(priceData),
      );
      final responseData = _safeDecode(response.body);
      if (response.statusCode == 200) {
        if (responseData['data'] != null) {
          final updatedProduct = ProductModel.fromJson(responseData['data']);
          final index = products.indexWhere((p) => p.id == productId);
          if (index != -1) products[index] = updatedProduct;
          if (selectedProduct.value?.id == productId) {
            selectedProduct.value = updatedProduct;
          }
        }
        Get.snackbar('Success', 'Price updated successfully');
        return true;
      } else {
        error.value = (responseData['message'] ?? 'Failed to update price').toString();
        Get.snackbar('Error', error.value);
        return false;
      }
    } catch (e) {
      error.value = 'Network error: ${e.toString()}';
      Get.snackbar('Error', error.value);
      return false;
    } finally {
      isUpdating.value = false;
    }
  }

  Future<bool> deleteProduct(String productId) async {
    try {
      isDeleting.value = true;
      error.value = '';
      final response = await http.delete(
        Uri.parse('$baseUrl/products/$productId'),
        headers: headers,
      );
      if (response.statusCode == 200 || response.statusCode == 204) {
        products.removeWhere((p) => p.id == productId);
        if (selectedProduct.value?.id == productId) {
          selectedProduct.value = null;
        }
        Get.snackbar('Success', 'Product deleted successfully');
        return true;
      } else {
        final responseData = _safeDecode(response.body);
        error.value = (responseData['message'] ?? 'Failed to delete product').toString();
        Get.snackbar('Error', error.value);
        return false;
      }
    } catch (e) {
      error.value = 'Network error: ${e.toString()}';
      Get.snackbar('Error', error.value);
      return false;
    } finally {
      isDeleting.value = false;
    }
  }

  Future<bool> duplicateProduct(String productId, String newProductName) async {
    try {
      isCreating.value = true;
      error.value = '';
      final response = await http.post(
        Uri.parse('$baseUrl/products/$productId/duplicate'),
        headers: headers,
        body: jsonEncode({'productName': newProductName}),
      );
      final responseData = _safeDecode(response.body);
      if (response.statusCode == 201 || response.statusCode == 200) {
        if (responseData['data'] != null) {
          final newProduct = ProductModel.fromJson(responseData['data']);
          products.insert(0, newProduct);
        }
        Get.snackbar('Success', 'Product duplicated successfully');
        return true;
      } else {
        error.value = (responseData['message'] ?? 'Failed to duplicate product').toString();
        Get.snackbar('Error', error.value);
        return false;
      }
    } catch (e) {
      error.value = 'Network error: ${e.toString()}';
      Get.snackbar('Error', error.value);
      return false;
    } finally {
      isCreating.value = false;
    }
  }

  Future<bool> batchUpdateStock(List<Map<String, dynamic>> stockUpdates) async {
    try {
      isUpdating.value = true;
      error.value = '';
      final response = await http.patch(
        Uri.parse('$baseUrl/products/batch/stock'),
        headers: headers,
        body: jsonEncode({'updates': stockUpdates}),
      );
      final responseData = _safeDecode(response.body);
      if (response.statusCode == 200) {
        if (responseData['data'] != null) {
          final List<dynamic> updatedProductsJson = responseData['data'];
          final updatedProducts = updatedProductsJson
              .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
              .toList();
          for (final updatedProduct in updatedProducts) {
            final index = products.indexWhere((p) => p.id == updatedProduct.id);
            if (index != -1) products[index] = updatedProduct;
          }
        }
        Get.snackbar('Success', 'Stock updated successfully');
        return true;
      } else {
        error.value = (responseData['message'] ?? 'Failed to update stock').toString();
        Get.snackbar('Error', error.value);
        return false;
      }
    } catch (e) {
      error.value = 'Network error: ${e.toString()}';
      Get.snackbar('Error', error.value);
      return false;
    } finally {
      isUpdating.value = false;
    }
  }

  Map<String, dynamic> _safeDecode(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) return decoded;
      return {'data': decoded};
    } catch (_) {
      return {'message': 'Invalid JSON', 'data': null};
    }
  }

  Future<void> fetchCategories() async {
  try {
    isCategoriesLoading.value = true;
    error.value = '';

    final response = await http.get(
      Uri.parse('$baseUrl/categories'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final body = response.body;
      final dynamic decoded = jsonDecode(body);

      // Case 1: API returns a top-level JSON array
      if (decoded is List) {
        final list = decoded
            .map((e) => CategoryModel.fromJson((e as Map).cast<String, dynamic>()))
            .toList();
        categories.assignAll(list);
      }
      // Case 2: API returns an envelope with data: []
      else if (decoded is Map && decoded['data'] is List) {
        final list = (decoded['data'] as List)
            .map((e) => CategoryModel.fromJson((e as Map).cast<String, dynamic>()))
            .toList();
        categories.assignAll(list);
      }
      // Unknown shape: clear categories for safety
      else {
        categories.clear();
      }
    } else {
      final resp = _safeDecode(response.body);
      error.value = (resp['message'] ?? 'Failed to fetch categories').toString();
      Get.snackbar('Error', error.value);
      categories.clear();
    }
  } catch (e) {
    error.value = 'Network error: ${e.toString()}';
    Get.snackbar('Error', error.value);
    categories.clear();
  } finally {
    isCategoriesLoading.value = false;
  }
}

  // UI helpers
}

