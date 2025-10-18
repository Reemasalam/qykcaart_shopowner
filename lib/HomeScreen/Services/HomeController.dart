import 'dart:convert';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:qykcart_shopowner/HomeScreen/Model/ShopModel.dart';
import 'package:qykcart_shopowner/HomeScreen/Model/ShopStatModel.dart';
import 'package:shared_preferences/shared_preferences.dart';


class HomeController extends GetxController {
  static const String baseUrl = 'http://145.223.19.248:3003/api/v1';
  
  // Observables
  final RxBool _isLoading = false.obs;
  final RxBool _isStatsLoading = false.obs;
  final RxList<ShopModel> _shops = <ShopModel>[].obs;
  final Rx<ShopModel?> _selectedShop = Rx<ShopModel?>(null);
  final Rx<ShopStatsModel> _shopStats = ShopStatsModel.defaultStats.obs;
   Rx<ShopModel?> get selectedShopObservable => _selectedShop;

  // Getters
  bool get isLoading => _isLoading.value;
  bool get isStatsLoading => _isStatsLoading.value;
  List<ShopModel> get shops => _shops;
  ShopModel? get selectedShop => _selectedShop.value;
  ShopStatsModel get shopStats => _shopStats.value;
  
  String get selectedShopName => _selectedShop.value?.shopName ?? 'No Shop Selected';
  String get selectedShopId => _selectedShop.value?.id ?? '';

  @override
  void onInit() {
    super.onInit();
    fetchUserShops();
  }

  // Fetch shops by owner ID
  Future<void> fetchUserShops() async {
    try {
      _isLoading.value = true;

      // Get user data from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final userData = prefs.getString('user_data');
      final accessToken = prefs.getString('access_token');
      
      if (userData == null || accessToken == null) {
        _showErrorMessage('User data not found. Please login again.');
        return;
      }

      final user = jsonDecode(userData);
      final ownerId = user['id'];

      final response = await http.get(
        Uri.parse('$baseUrl/shops/by-owner/$ownerId'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> responseData = jsonDecode(response.body);
        
        _shops.clear();
        for (var shopData in responseData) {
          _shops.add(ShopModel.fromJson(shopData));
        }

        // Set first shop as selected if available
        if (_shops.isNotEmpty) {
          _selectedShop.value = _shops.first;
          // Fetch stats for the selected shop
          await fetchShopStats();
        }

        if (_shops.isNotEmpty) {
          _showSuccessMessage('${_shops.length} shop(s) loaded successfully');
        } else {
          _showInfoMessage('No shops found. Please add a shop first.');
        }
      } else {
        final responseData = jsonDecode(response.body);
        _showErrorMessage(responseData['message'] ?? 'Failed to load shops');
      }
    } catch (e) {
      _showErrorMessage('Network error occurred while loading shops');
    } finally {
      _isLoading.value = false;
    }
  }

  // Change selected shop
  void selectShop(ShopModel shop) {
    if (_selectedShop.value?.id != shop.id) {
      _selectedShop.value = shop;
      fetchShopStats(); // Fetch new stats for the selected shop
    }
  }

  // Select shop by ID
  void selectShopById(String shopId) {
    final shop = _shops.firstWhereOrNull((s) => s.id == shopId);
    if (shop != null) {
      selectShop(shop);
    }
  }

  // Fetch shop statistics
  Future<void> fetchShopStats() async {
    if (_selectedShop.value == null) return;

    try {
      _isStatsLoading.value = true;

      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('access_token');
      
      if (accessToken == null) return;

      // This is a placeholder endpoint - replace with actual stats endpoint
      final response = await http.get(
        Uri.parse('$baseUrl/shops/${_selectedShop.value!.id}/stats/today'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        _shopStats.value = ShopStatsModel.fromJson(responseData);
      } else {
        // Use default stats if API call fails
        _shopStats.value = ShopStatsModel.defaultStats;
      }
    } catch (e) {
      // Use default stats if error occurs
      _shopStats.value = ShopStatsModel.defaultStats;
    } finally {
      _isStatsLoading.value = false;
    }
  }

  // Get formatted revenue for display
  String getFormattedRevenue() {
    return _shopStats.value.formattedTodayRevenue;
  }

  // Get orders count
  String getOrdersCount() {
    return _shopStats.value.todayOrders.toString();
  }

  // Get products count
  String getProductsCount() {
    return _shopStats.value.totalProducts.toString();
  }

  // Check if shop is currently open
  bool isShopOpen() {
    if (_selectedShop.value == null) return false;
    
    final now = DateTime.now();
    final currentDay = _getCurrentDayName().toLowerCase();
    
    // Check if current day is in working days
    if (!_selectedShop.value!.workingDays.contains(currentDay)) {
      return false;
    }

    // Check if current time is within opening hours
    try {
      final openingTime = _parseTime(_selectedShop.value!.openingTime);
      final closingTime = _parseTime(_selectedShop.value!.closingTime);
      final currentTime = TimeOfDay.fromDateTime(now);
      
      final currentMinutes = currentTime.hour * 60 + currentTime.minute;
      final openingMinutes = openingTime.hour * 60 + openingTime.minute;
      final closingMinutes = closingTime.hour * 60 + closingTime.minute;
      
      return currentMinutes >= openingMinutes && currentMinutes <= closingMinutes;
    } catch (e) {
      return true; // Default to open if parsing fails
    }
  }

  // Get shop status text
  String getShopStatusText() {
    if (_selectedShop.value == null) return 'No Shop Selected';
    
    if (!_selectedShop.value!.isActive) {
      return 'Shop Inactive';
    }
    
    return isShopOpen() ? 'Open Now' : 'Closed';
  }

  // Get shop status color
  Color getShopStatusColor() {
    if (_selectedShop.value == null) return Colors.grey;
    
    if (!_selectedShop.value!.isActive) {
      return Colors.red;
    }
    
    return isShopOpen() ? Colors.green : Colors.orange;
  }

  // Get shop operating hours
  String getOperatingHours() {
    return _selectedShop.value?.operatingHours ?? 'Not set';
  }

  // Get shop address
  String getShopAddress() {
    return _selectedShop.value?.fullAddress ?? 'Address not available';
  }

  // Get shop rating
  String getShopRating() {
    return _selectedShop.value?.rating ?? '0.0';
  }

  // Get delivery status
  String getDeliveryStatus() {
    if (_selectedShop.value == null) return 'Not Available';
    return _selectedShop.value!.isDeliveryAvailable ? 'Available' : 'Not Available';
  }

  // Get delivery radius
  String getDeliveryRadius() {
    return '${_selectedShop.value?.deliveryRadius ?? "0"} km radius';
  }

  // Get working days count
  String getWorkingDaysCount() {
    return '${_selectedShop.value?.workingDays.length ?? 0} days';
  }

  // Helper methods
  String _getCurrentDayName() {
    final days = ['monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday'];
    return days[DateTime.now().weekday - 1];
  }

  TimeOfDay _parseTime(String timeString) {
    final parts = timeString.split(':');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  // Refresh shops data
  Future<void> refreshShops() async {
    await fetchUserShops();
  }

  // Refresh stats data
  Future<void> refreshStats() async {
    await fetchShopStats();
  }

  // Refresh all data
  Future<void> refreshAll() async {
    await Future.wait([
      fetchUserShops(),
      if (_selectedShop.value != null) fetchShopStats(),
    ]);
  }

  // Show messages
  void _showSuccessMessage(String message) {
    Get.snackbar(
      'Success',
      message,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void _showErrorMessage(String message) {
    Get.snackbar(
      'Error',
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
    );
  }

  void _showInfoMessage(String message) {
    Get.snackbar(
      'Info',
      message,
      backgroundColor: Colors.blue,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
    );
  }
}
