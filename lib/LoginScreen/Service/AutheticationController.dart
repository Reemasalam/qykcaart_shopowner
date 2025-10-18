import 'dart:convert';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  static const String baseUrl = 'http://145.223.19.248:3003/api/v1';
  
  // Observables
  final RxBool _isLoading = false.obs;
  final RxBool _isLoggedIn = false.obs;
  final Rx<Map<String, dynamic>> _currentUser = Rx<Map<String, dynamic>>({});
  final RxString _accessToken = ''.obs;

  // Getters
  bool get isLoading => _isLoading.value;
  bool get isLoggedIn => _isLoggedIn.value;
  Map<String, dynamic> get currentUser => _currentUser.value;
  String get accessToken => _accessToken.value;

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  // Check if user is already logged in
  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userData = prefs.getString('user_data');
    
    if (token != null && userData != null) {
      _accessToken.value = token;
      _currentUser.value = jsonDecode(userData);
      _isLoggedIn.value = true;
    }
  }

  // Register new user
  Future<bool> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    try {
      _isLoading.value = true;

      // Format phone number
      String formattedPhone = phone.startsWith('+91') ? phone : '+91$phone';

      final response = await http.post(
        Uri.parse('$baseUrl/users'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'name': name,
          'email': email,
          'phone': formattedPhone,
          'profilePicture': 'https://example.com/profile.jpg',
          'password': password,
          'role': 'shop-owner',
          'status': 'active',
        }),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        _showSuccessMessage('Registration successful! Please verify your phone number.');
        return true;
      } else {
        _showErrorMessage(responseData['message'] ?? 'Registration failed');
        return false;
      }
    } catch (e) {
      _showErrorMessage('Network error occurred');
      return false;
    } finally {
      _isLoading.value = false;
    }
  }

  // Send OTP
  Future<bool> sendOtp(String phoneNumber) async {
    try {
      _isLoading.value = true;

      // Format phone number
      String formattedPhone = phoneNumber.startsWith('+91') ? phoneNumber : '+91$phoneNumber';

      final response = await http.post(
        Uri.parse('$baseUrl/auth/send-otp'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'phone': formattedPhone,
        }),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        _showSuccessMessage('OTP sent successfully');
        return true;
      } else {
        _showErrorMessage(responseData['message'] ?? 'Failed to send OTP');
        return false;
      }
    } catch (e) {
      _showErrorMessage('Network error occurred');
      return false;
    } finally {
      _isLoading.value = false;
    }
  }

  // Verify OTP
  Future<bool> verifyOtp(String phoneNumber, String otp) async {
    try {
      _isLoading.value = true;

      // Format phone number
      String formattedPhone = phoneNumber.startsWith('+91') ? phoneNumber : '+91$phoneNumber';

      final response = await http.post(
        Uri.parse('$baseUrl/auth/verify-otp'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'phone': formattedPhone,
          'otp': otp,
        }),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Save authentication data
        await _saveAuthData(responseData);
        
        _showSuccessMessage('Login successful!');
        return true;
      } else {
        _showErrorMessage(responseData['message'] ?? 'Invalid OTP');
        return false;
      }
    } catch (e) {
      _showErrorMessage('Network error occurred');
      return false;
    } finally {
      _isLoading.value = false;
    }
  }

  // Save authentication data locally
  Future<void> _saveAuthData(Map<String, dynamic> authData) async {
    final prefs = await SharedPreferences.getInstance();
    
    final accessToken = authData['accessToken'] ?? '';
    final refreshToken = authData['refreshToken'] ?? '';
    final userData = authData['user'] ?? {};
    
    // Save tokens and user data
    await prefs.setString('access_token', accessToken);
    await prefs.setString('refresh_token', refreshToken);
    await prefs.setString('user_data', jsonEncode(userData));
    await prefs.setBool('is_logged_in', true);
    
    // Update observables
    _accessToken.value = accessToken;
    _currentUser.value = userData;
    _isLoggedIn.value = true;
  }

  // Complete registration with OTP verification
  Future<bool> completeRegistration({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    // Step 1: Register user
    final registrationSuccess = await register(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );

    if (registrationSuccess) {
      // Step 2: Send OTP for verification
      return await sendOtp(phone);
    }
    return false;
  }

  // Update user profile
  Future<bool> updateProfile({
    String? name,
    String? email,
  }) async {
    try {
      _isLoading.value = true;

      final updateData = <String, dynamic>{};
      if (name != null) updateData['name'] = name;
      if (email != null) updateData['email'] = email;

      final response = await http.put(
        Uri.parse('$baseUrl/user/profile'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $_accessToken',
        },
        body: jsonEncode(updateData),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // Update local user data
        final updatedUser = Map<String, dynamic>.from(_currentUser.value);
        updatedUser.addAll(updateData);
        _currentUser.value = updatedUser;
        
        // Save to storage
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_data', jsonEncode(updatedUser));
        
        _showSuccessMessage('Profile updated successfully');
        return true;
      } else {
        _showErrorMessage(responseData['message'] ?? 'Update failed');
        return false;
      }
    } catch (e) {
      _showErrorMessage('Network error occurred');
      return false;
    } finally {
      _isLoading.value = false;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      _isLoading.value = true;

      // Clear local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('access_token');
      await prefs.remove('refresh_token');
      await prefs.remove('user_data');
      await prefs.remove('is_logged_in');
      
      // Clear observables
      _accessToken.value = '';
      _currentUser.value = {};
      _isLoggedIn.value = false;
      
      _showSuccessMessage('Logged out successfully');
      
      // Navigate to login
      Get.offAllNamed('/login');
      
    } catch (e) {
      _showErrorMessage('Logout failed');
    } finally {
      _isLoading.value = false;
    }
  }

  // Helper methods
  String getUserName() {
    return _currentUser.value['name'] ?? 'User';
  }

  String getUserEmail() {
    return _currentUser.value['email'] ?? '';
  }

  String getUserPhone() {
    final phone = _currentUser.value['phone'] ?? '';
    if (phone.startsWith('+91')) {
      return phone.substring(3);
    }
    return phone;
  }

  bool checkAuth() {
    return _isLoggedIn.value && _accessToken.value.isNotEmpty;
  }

  // Validation helpers
  bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  bool isValidPhone(String phone) {
    return RegExp(r'^\d{10}$').hasMatch(phone);
  }

  bool isValidPassword(String password) {
    return password.length >= 6;
  }

  String getPasswordStrengthMessage(String password) {
    if (password.isEmpty) return 'Password is required';
    if (password.length < 6) return 'Password must be at least 6 characters';
    if (password.length < 8) return 'Password strength: Weak';
    if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)').hasMatch(password)) {
      return 'Password strength: Medium';
    }
    return 'Password strength: Strong';
  }

  // Show messages
  void _showSuccessMessage(String message) {
    Get.snackbar(
      'Success',
      message,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
    );
  }

  void _showErrorMessage(String message) {
    Get.snackbar(
      'Error',
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 4),
    );
  }
}
