

class ProductModel {
  final String id;
  final String productName;
  final String description;
  final String image;
  final double salePrice;
  final double discountPrice;
  final bool hasStock;
  final String unit;
  final int quantity;
  final String status;
  final String sku;
  final double weight;
  final List<String> images;
  final Map<String, dynamic> specifications;
  final double rating;
  final int totalReviews;
  final int stockQuantity;
  final int minStockLevel;
  final double costPrice;
  final int viewCount;
  final int orderCount;
  final ShopModel shop;
  final String shopId;
  final CategoryModel category;
  final String categoryId;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProductModel({
    required this.id,
    required this.productName,
    required this.description,
    required this.image,
    required this.salePrice,
    required this.discountPrice,
    required this.hasStock,
    required this.unit,
    required this.quantity,
    required this.status,
    required this.sku,
    required this.weight,
    required this.images,
    required this.specifications,
    required this.rating,
    required this.totalReviews,
    required this.stockQuantity,
    required this.minStockLevel,
    required this.costPrice,
    required this.viewCount,
    required this.orderCount,
    required this.shop,
    required this.shopId,
    required this.category,
    required this.categoryId,
    required this.createdAt,
    required this.updatedAt,
  });

  // Computed
  bool get isActive => status == "active";
  bool get isOnSale => discountPrice > 0 && discountPrice < salePrice;
  double get finalPrice => isOnSale ? discountPrice : salePrice;
  double get discountPercentage =>
      isOnSale ? ((salePrice - discountPrice) / salePrice) * 100 : 0;
  bool get isLowStock => stockQuantity <= minStockLevel;
  bool get isOutOfStock => stockQuantity <= 0;
  String get stockStatus =>
      isOutOfStock ? "Out of Stock" : isLowStock ? "Low Stock" : "In Stock";
  String get formattedFinalPrice => "\$${finalPrice.toStringAsFixed(2)}";
  double get profit => finalPrice - costPrice;
  double get profitMargin => costPrice > 0 ? (profit / finalPrice) * 100 : 0;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: (json['id'] ?? '').toString(),
      productName: (json['productName'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      image: (json['image'] ?? '').toString(),
      salePrice: parseDouble(json['salePrice']),
      discountPrice: parseDouble(json['discountPrice']),
      hasStock: parseBool(json['hasStock']),
      unit: (json['unit'] ?? '').toString(),
      quantity: parseInt(json['quantity']),
      status: (json['status'] ?? 'inactive').toString(),
      sku: (json['sku'] ?? '').toString(),
      weight: parseDouble(json['weight']),
      images: parseStringList(json['images']),
      specifications: parseMap(json['specifications']),
      rating: parseDouble(json['rating']),
      totalReviews: parseInt(json['totalReviews']),
      stockQuantity: parseInt(json['stockQuantity']),
      minStockLevel: parseInt(json['minStockLevel']),
      costPrice: parseDouble(json['costPrice']),
      viewCount: parseInt(json['viewCount']),
      orderCount: parseInt(json['orderCount']),
      shop: ShopModel.fromJson(parseMap(json['shop'])),
      shopId: (json['shopId'] ?? '').toString(),
      category: CategoryModel.fromJson(parseMap(json['category'])),
      categoryId: (json['categoryId'] ?? '').toString(),
      createdAt: parseDate(json['createdAt']),
      updatedAt: parseDate(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productName': productName,
      'description': description,
      'image': image,
      'salePrice': salePrice,
      'discountPrice': discountPrice,
      'hasStock': hasStock,
      'unit': unit,
      'quantity': quantity,
      'status': status,
      'sku': sku,
      'weight': weight,
      'images': images,
      'specifications': specifications,
      'rating': rating,
      'totalReviews': totalReviews,
      'stockQuantity': stockQuantity,
      'minStockLevel': minStockLevel,
      'costPrice': costPrice,
      'viewCount': viewCount,
      'orderCount': orderCount,
      'shop': shop.toJson(),
      'shopId': shopId,
      'category': category.toJson(),
      'categoryId': categoryId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  ProductModel copyWith({
    String? id,
    String? productName,
    String? description,
    String? image,
    double? salePrice,
    double? discountPrice,
    bool? hasStock,
    String? unit,
    int? quantity,
    String? status,
    String? sku,
    double? weight,
    List<String>? images,
    Map<String, dynamic>? specifications,
    double? rating,
    int? totalReviews,
    int? stockQuantity,
    int? minStockLevel,
    double? costPrice,
    int? viewCount,
    int? orderCount,
    ShopModel? shop,
    String? shopId,
    CategoryModel? category,
    String? categoryId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      productName: productName ?? this.productName,
      description: description ?? this.description,
      image: image ?? this.image,
      salePrice: salePrice ?? this.salePrice,
      discountPrice: discountPrice ?? this.discountPrice,
      hasStock: hasStock ?? this.hasStock,
      unit: unit ?? this.unit,
      quantity: quantity ?? this.quantity,
      status: status ?? this.status,
      sku: sku ?? this.sku,
      weight: weight ?? this.weight,
      images: images ?? this.images,
      specifications: specifications ?? this.specifications,
      rating: rating ?? this.rating,
      totalReviews: totalReviews ?? this.totalReviews,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      minStockLevel: minStockLevel ?? this.minStockLevel,
      costPrice: costPrice ?? this.costPrice,
      viewCount: viewCount ?? this.viewCount,
      orderCount: orderCount ?? this.orderCount,
      shop: shop ?? this.shop,
      shopId: shopId ?? this.shopId,
      category: category ?? this.category,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ShopModel {
  final String id;
  final String shopName;
  final String address;
  final String zipCode;
  final String city;
  final String state;
  final String district;
  final bool hasOwnDeliveryPartner;
  final double latitude;
  final double longitude;
  final String status;
  final String openingTime;
  final String closingTime;
  final List<String> workingDays;
  final String contactPhone;
  final String contactEmail;
  final String description;
  final String shopImage;
  final List<String>? amenities;
  final double rating;
  final int totalReviews;
  final bool isDeliveryAvailable;
  final double deliveryRadius;
  final bool hasStockAvailability;
  final double deliveryFee;
  final UserModel owner;
  final String ownerId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isOpen;
  final bool isActive;
  final String fullAddress;

  ShopModel({
    required this.id,
    required this.shopName,
    required this.address,
    required this.zipCode,
    required this.city,
    required this.state,
    required this.district,
    required this.hasOwnDeliveryPartner,
    required this.latitude,
    required this.longitude,
    required this.status,
    required this.openingTime,
    required this.closingTime,
    required this.workingDays,
    required this.contactPhone,
    required this.contactEmail,
    required this.description,
    required this.shopImage,
    this.amenities,
    required this.rating,
    required this.totalReviews,
    required this.isDeliveryAvailable,
    required this.deliveryRadius,
    required this.hasStockAvailability,
    required this.deliveryFee,
    required this.owner,
    required this.ownerId,
    required this.createdAt,
    required this.updatedAt,
    required this.isOpen,
    required this.isActive,
    required this.fullAddress,
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) {
    return ShopModel(
      id: (json['id'] ?? '').toString(),
      shopName: (json['shopName'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
      zipCode: (json['zipCode'] ?? '').toString(),
      city: (json['city'] ?? '').toString(),
      state: (json['state'] ?? '').toString(),
      district: (json['district'] ?? '').toString(),
      hasOwnDeliveryPartner: parseBool(json['hasOwnDeliveryPartner']),
      latitude: parseDouble(json['latitude']),
      longitude: parseDouble(json['longitude']),
      status: (json['status'] ?? 'inactive').toString(),
      openingTime: (json['openingTime'] ?? '').toString(),
      closingTime: (json['closingTime'] ?? '').toString(),
      workingDays: parseStringList(json['workingDays']),
      contactPhone: (json['contactPhone'] ?? '').toString(),
      contactEmail: (json['contactEmail'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      shopImage: (json['shopImage'] ?? '').toString(),
      amenities: json['amenities'] == null ? null : parseStringList(json['amenities']),
      rating: parseDouble(json['rating']),
      totalReviews: parseInt(json['totalReviews']),
      isDeliveryAvailable: parseBool(json['isDeliveryAvailable']),
      deliveryRadius: parseDouble(json['deliveryRadius']),
      hasStockAvailability: parseBool(json['hasStockAvailability']),
      deliveryFee: parseDouble(json['deliveryFee']),
      owner: UserModel.fromJson(parseMap(json['owner'])),
      ownerId: (json['ownerId'] ?? '').toString(),
      createdAt: parseDate(json['createdAt']),
      updatedAt: parseDate(json['updatedAt']),
      isOpen: parseBool(json['isOpen']),
      isActive: parseBool(json['isActive']),
      fullAddress: (json['fullAddress'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'shopName': shopName,
      'address': address,
      'zipCode': zipCode,
      'city': city,
      'state': state,
      'district': district,
      'hasOwnDeliveryPartner': hasOwnDeliveryPartner,
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      'openingTime': openingTime,
      'closingTime': closingTime,
      'workingDays': workingDays,
      'contactPhone': contactPhone,
      'contactEmail': contactEmail,
      'description': description,
      'shopImage': shopImage,
      'amenities': amenities,
      'rating': rating,
      'totalReviews': totalReviews,
      'isDeliveryAvailable': isDeliveryAvailable,
      'deliveryRadius': deliveryRadius,
      'hasStockAvailability': hasStockAvailability,
      'deliveryFee': deliveryFee,
      'owner': owner.toJson(),
      'ownerId': ownerId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isOpen': isOpen,
      'isActive': isActive,
      'fullAddress': fullAddress,
    };
  }
}

class CategoryModel {
  final String id;
  final String name;
  final String slug;
  final String description;
  final String image;
  final String? parentId;
  final String? parent;
  final String? children;
  final String status;
  final int sortOrder;
  final String createdById;
  final UserModel createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final String fullPath;

  CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.image,
    this.parentId,
    this.parent,
    this.children,
    required this.status,
    required this.sortOrder,
    required this.createdById,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    required this.fullPath,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      slug: (json['slug'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      image: (json['image'] ?? '').toString(),
      parentId: json['parentId']?.toString(),
      parent: json['parent']?.toString(),
      children: json['children']?.toString(),
      status: (json['status'] ?? 'inactive').toString(),
      sortOrder: parseInt(json['sortOrder']),
      createdById: (json['createdById'] ?? '').toString(),
      createdBy: UserModel.fromJson(parseMap(json['createdBy'])),
      createdAt: parseDate(json['createdAt']),
      updatedAt: parseDate(json['updatedAt']),
      isActive: parseBool(json['isActive']),
      fullPath: (json['fullPath'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'image': image,
      'parentId': parentId,
      'parent': parent,
      'children': children,
      'status': status,
      'sortOrder': sortOrder,
      'createdById': createdById,
      'createdBy': createdBy.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
      'fullPath': fullPath,
    };
  }
}

class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profilePicture;
  final String role;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isSuperAdmin;
  final bool isShopOwner;
  final bool isUser;
  final bool isDeliveryPartner;
  final bool isActive;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profilePicture,
    required this.role,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.isSuperAdmin,
    required this.isShopOwner,
    required this.isUser,
    required this.isDeliveryPartner,
    required this.isActive,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      profilePicture: (json['profilePicture'] ?? '').toString(),
      role: (json['role'] ?? '').toString(),
      status: (json['status'] ?? 'inactive').toString(),
      createdAt: parseDate(json['createdAt']),
      updatedAt: parseDate(json['updatedAt']),
      isSuperAdmin: parseBool(json['isSuperAdmin']),
      isShopOwner: parseBool(json['isShopOwner']),
      isUser: parseBool(json['isUser']),
      isDeliveryPartner: parseBool(json['isDeliveryPartner']),
      isActive: parseBool(json['isActive']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profilePicture': profilePicture,
      'role': role,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isSuperAdmin': isSuperAdmin,
      'isShopOwner': isShopOwner,
      'isUser': isUser,
      'isDeliveryPartner': isDeliveryPartner,
      'isActive': isActive,
    };
  }
}

// ---------- Parsing helpers ----------

int parseInt(dynamic v, {int fallback = 0}) {
  if (v == null) return fallback;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is String) {
    final s = v.trim();
    final i = int.tryParse(s);
    if (i != null) return i;
    final d = double.tryParse(s);
    if (d != null) return d.toInt();
  }
  return fallback;
}

double parseDouble(dynamic v, {double fallback = 0.0}) {
  if (v == null) return fallback;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  if (v is String) {
    final d = double.tryParse(v.trim());
    if (d != null) return d;
  }
  return fallback;
}

bool parseBool(dynamic v, {bool fallback = false}) {
  if (v == null) return fallback;
  if (v is bool) return v;
  if (v is num) return v != 0;
  if (v is String) {
    final s = v.toLowerCase().trim();
    if (s == 'true' || s == '1' || s == 'yes') return true;
    if (s == 'false' || s == '0' || s == 'no') return false;
  }
  return fallback;
}

DateTime parseDate(dynamic v, {DateTime? fallback}) {
  final fb = fallback ?? DateTime.fromMillisecondsSinceEpoch(0);
  if (v == null) return fb;
  if (v is DateTime) return v;
  if (v is int) {
    // assume millis since epoch if >= 10 digits, else seconds
    if (v > 10000000000) return DateTime.fromMillisecondsSinceEpoch(v);
    return DateTime.fromMillisecondsSinceEpoch(v * 1000);
  }
  if (v is String) {
    final s = v.trim();
    final iso = DateTime.tryParse(s);
    if (iso != null) return iso;
    final asInt = int.tryParse(s);
    if (asInt != null) {
      if (s.length > 10) return DateTime.fromMillisecondsSinceEpoch(asInt);
      return DateTime.fromMillisecondsSinceEpoch(asInt * 1000);
    }
  }
  return fb;
}

List<String> parseStringList(dynamic v) {
  if (v is List) {
    return v.map((e) => e?.toString() ?? '').where((e) => e.isNotEmpty).toList();
  }
  return const [];
}

Map<String, dynamic> parseMap(dynamic v) {
  if (v is Map<String, dynamic>) return v;
  if (v is Map) return Map<String, dynamic>.from(v);
  return <String, dynamic>{};
}
