class ShopStatsModel {
  final int totalOrders;
  final double totalRevenue;
  final int totalProducts;
  final int pendingOrders;
  final int completedOrders;
  final int cancelledOrders;
  final int todayOrders;
  final double todayRevenue;
  final int thisWeekOrders;
  final double thisWeekRevenue;
  final int thisMonthOrders;
  final double thisMonthRevenue;

  ShopStatsModel({
    required this.totalOrders,
    required this.totalRevenue,
    required this.totalProducts,
    required this.pendingOrders,
    required this.completedOrders,
    required this.cancelledOrders,
    required this.todayOrders,
    required this.todayRevenue,
    required this.thisWeekOrders,
    required this.thisWeekRevenue,
    required this.thisMonthOrders,
    required this.thisMonthRevenue,
  });

  factory ShopStatsModel.fromJson(Map<String, dynamic> json) {
    return ShopStatsModel(
      totalOrders: json['totalOrders'] ?? 0,
      totalRevenue: (json['totalRevenue'] ?? 0).toDouble(),
      totalProducts: json['totalProducts'] ?? 0,
      pendingOrders: json['pendingOrders'] ?? 0,
      completedOrders: json['completedOrders'] ?? 0,
      cancelledOrders: json['cancelledOrders'] ?? 0,
      todayOrders: json['todayOrders'] ?? 0,
      todayRevenue: (json['todayRevenue'] ?? 0).toDouble(),
      thisWeekOrders: json['thisWeekOrders'] ?? 0,
      thisWeekRevenue: (json['thisWeekRevenue'] ?? 0).toDouble(),
      thisMonthOrders: json['thisMonthOrders'] ?? 0,
      thisMonthRevenue: (json['thisMonthRevenue'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalOrders': totalOrders,
      'totalRevenue': totalRevenue,
      'totalProducts': totalProducts,
      'pendingOrders': pendingOrders,
      'completedOrders': completedOrders,
      'cancelledOrders': cancelledOrders,
      'todayOrders': todayOrders,
      'todayRevenue': todayRevenue,
      'thisWeekOrders': thisWeekOrders,
      'thisWeekRevenue': thisWeekRevenue,
      'thisMonthOrders': thisMonthOrders,
      'thisMonthRevenue': thisMonthRevenue,
    };
  }

  // Helper methods
  String getFormattedRevenue(double revenue) {
    if (revenue >= 100000) {
      return '₹${(revenue / 100000).toStringAsFixed(1)}L';
    } else if (revenue >= 1000) {
      return '₹${(revenue / 1000).toStringAsFixed(1)}K';
    } else {
      return '₹${revenue.toStringAsFixed(0)}';
    }
  }

  String get formattedTotalRevenue => getFormattedRevenue(totalRevenue);
  String get formattedTodayRevenue => getFormattedRevenue(todayRevenue);
  String get formattedWeekRevenue => getFormattedRevenue(thisWeekRevenue);
  String get formattedMonthRevenue => getFormattedRevenue(thisMonthRevenue);

  double get orderCompletionRate {
    if (totalOrders == 0) return 0.0;
    return (completedOrders / totalOrders) * 100;
  }

  ShopStatsModel copyWith({
    int? totalOrders,
    double? totalRevenue,
    int? totalProducts,
    int? pendingOrders,
    int? completedOrders,
    int? cancelledOrders,
    int? todayOrders,
    double? todayRevenue,
    int? thisWeekOrders,
    double? thisWeekRevenue,
    int? thisMonthOrders,
    double? thisMonthRevenue,
  }) {
    return ShopStatsModel(
      totalOrders: totalOrders ?? this.totalOrders,
      totalRevenue: totalRevenue ?? this.totalRevenue,
      totalProducts: totalProducts ?? this.totalProducts,
      pendingOrders: pendingOrders ?? this.pendingOrders,
      completedOrders: completedOrders ?? this.completedOrders,
      cancelledOrders: cancelledOrders ?? this.cancelledOrders,
      todayOrders: todayOrders ?? this.todayOrders,
      todayRevenue: todayRevenue ?? this.todayRevenue,
      thisWeekOrders: thisWeekOrders ?? this.thisWeekOrders,
      thisWeekRevenue: thisWeekRevenue ?? this.thisWeekRevenue,
      thisMonthOrders: thisMonthOrders ?? this.thisMonthOrders,
      thisMonthRevenue: thisMonthRevenue ?? this.thisMonthRevenue,
    );
  }

  // Default stats for fallback
  static ShopStatsModel get defaultStats => ShopStatsModel(
    totalOrders: 24,
    totalRevenue: 12500.0,
    totalProducts: 156,
    pendingOrders: 8,
    completedOrders: 16,
    cancelledOrders: 0,
    todayOrders: 24,
    todayRevenue: 12500.0,
    thisWeekOrders: 120,
    thisWeekRevenue: 45000.0,
    thisMonthOrders: 450,
    thisMonthRevenue: 150000.0,
  );
}
