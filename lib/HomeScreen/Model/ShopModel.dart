class ShopModel {
  final String id;
  final String shopName;
  final String address;
  final String zipCode;
  final String city;
  final String state;
  final String district;
  final bool hasOwnDeliveryPartner;
  final String latitude;
  final String longitude;
  final String status;
  final String openingTime;
  final String closingTime;
  final List<String> workingDays;
  final String contactPhone;
  final String contactEmail;
  final String description;
  final String shopImage;
  final List<String> amenities;
  final String rating;
  final int totalReviews;
  final bool isDeliveryAvailable;
  final String deliveryRadius;
  final bool hasStockAvailability;
  final String deliveryFee;
  final OwnerModel owner;
  final String ownerId;
  final String createdAt;
  final String updatedAt;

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
    required this.amenities,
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
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) {
    return ShopModel(
      id: json['id'] ?? '',
      shopName: json['shopName'] ?? '',
      address: json['address'] ?? '',
      zipCode: json['zipCode'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      district: json['district'] ?? '',
      hasOwnDeliveryPartner: json['hasOwnDeliveryPartner'] ?? false,
      latitude: json['latitude'] ?? '0.0',
      longitude: json['longitude'] ?? '0.0',
      status: json['status'] ?? '',
      openingTime: json['openingTime'] ?? '',
      closingTime: json['closingTime'] ?? '',
      workingDays: List<String>.from(json['workingDays'] ?? []),
      contactPhone: json['contactPhone'] ?? '',
      contactEmail: json['contactEmail'] ?? '',
      description: json['description'] ?? '',
      shopImage: json['shopImage'] ?? '',
      amenities: List<String>.from(json['amenities'] ?? []),
      rating: json['rating']?.toString() ?? '0.0',
      totalReviews: json['totalReviews'] ?? 0,
      isDeliveryAvailable: json['isDeliveryAvailable'] ?? false,
      deliveryRadius: json['deliveryRadius']?.toString() ?? '0.0',
      hasStockAvailability: json['hasStockAvailability'] ?? false,
      deliveryFee: json['deliveryFee']?.toString() ?? '0.0',
      owner: OwnerModel.fromJson(json['owner'] ?? {}),
      ownerId: json['ownerId'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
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
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  ShopModel copyWith({
    String? id,
    String? shopName,
    String? address,
    String? zipCode,
    String? city,
    String? state,
    String? district,
    bool? hasOwnDeliveryPartner,
    String? latitude,
    String? longitude,
    String? status,
    String? openingTime,
    String? closingTime,
    List<String>? workingDays,
    String? contactPhone,
    String? contactEmail,
    String? description,
    String? shopImage,
    List<String>? amenities,
    String? rating,
    int? totalReviews,
    bool? isDeliveryAvailable,
    String? deliveryRadius,
    bool? hasStockAvailability,
    String? deliveryFee,
    OwnerModel? owner,
    String? ownerId,
    String? createdAt,
    String? updatedAt,
  }) {
    return ShopModel(
      id: id ?? this.id,
      shopName: shopName ?? this.shopName,
      address: address ?? this.address,
      zipCode: zipCode ?? this.zipCode,
      city: city ?? this.city,
      state: state ?? this.state,
      district: district ?? this.district,
      hasOwnDeliveryPartner: hasOwnDeliveryPartner ?? this.hasOwnDeliveryPartner,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
      openingTime: openingTime ?? this.openingTime,
      closingTime: closingTime ?? this.closingTime,
      workingDays: workingDays ?? this.workingDays,
      contactPhone: contactPhone ?? this.contactPhone,
      contactEmail: contactEmail ?? this.contactEmail,
      description: description ?? this.description,
      shopImage: shopImage ?? this.shopImage,
      amenities: amenities ?? this.amenities,
      rating: rating ?? this.rating,
      totalReviews: totalReviews ?? this.totalReviews,
      isDeliveryAvailable: isDeliveryAvailable ?? this.isDeliveryAvailable,
      deliveryRadius: deliveryRadius ?? this.deliveryRadius,
      hasStockAvailability: hasStockAvailability ?? this.hasStockAvailability,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      owner: owner ?? this.owner,
      ownerId: ownerId ?? this.ownerId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Helper methods
  bool get isActive => status.toLowerCase() == 'active';
  
  double get ratingValue => double.tryParse(rating) ?? 0.0;
  
  double get deliveryRadiusValue => double.tryParse(deliveryRadius) ?? 0.0;
  
  double get deliveryFeeValue => double.tryParse(deliveryFee) ?? 0.0;
  
  String get fullAddress => '$address, $city, $state - $zipCode';
  
  String get workingDaysText => workingDays.isEmpty ? 'No working days set' : workingDays.join(', ');
  
  String get operatingHours => '$openingTime - $closingTime';
}

class OwnerModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? profilePicture;
  final String role;
  final String status;
  final String createdAt;
  final String updatedAt;

  OwnerModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.profilePicture,
    required this.role,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OwnerModel.fromJson(Map<String, dynamic> json) {
    return OwnerModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profilePicture: json['profilePicture'],
      role: json['role'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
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
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  OwnerModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? profilePicture,
    String? role,
    String? status,
    String? createdAt,
    String? updatedAt,
  }) {
    return OwnerModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profilePicture: profilePicture ?? this.profilePicture,
      role: role ?? this.role,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
