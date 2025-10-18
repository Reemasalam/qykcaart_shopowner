import 'package:flutter/material.dart';
import 'package:qykcart_shopowner/Src/AppColors.dart';
import 'CreateOrderScreen.dart';
import 'OrderDetailScreen.dart'; // Import your existing OrderDetailScreen

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  String selectedFilter = 'All';
  final List<String> filterOptions = ['All', 'Pending', 'Confirmed', 'Preparing', 'Out for Delivery', 'Delivered', 'Cancelled'];
  
  List<Order> orders = [
    Order(
      id: 'ORD001',
      customerName: 'John Doe',
      customerPhone: '9876543210',
      items: [
        {'name': 'Organic Apples', 'quantity': 2, 'price': 100.0},
        {'name': 'Basmati Rice 1kg', 'quantity': 1, 'price': 80.0},
      ],
      status: OrderStatus.pending,
      totalAmount: 280.0,
      orderDate: DateTime.now().subtract(const Duration(hours: 2)),
      deliveryAddress: '123 Main Street, Downtown Area, City - 400001',
      paymentMethod: 'Cash',
    ),
    Order(
      id: 'ORD002',
      customerName: 'Sarah Wilson',
      customerPhone: '9876543211',
      items: [
        {'name': 'Fresh Milk 1L', 'quantity': 3, 'price': 55.0},
      ],
      status: OrderStatus.confirmed,
      totalAmount: 165.0,
      orderDate: DateTime.now().subtract(const Duration(hours: 4)),
      deliveryAddress: '456 Oak Avenue, Suburbs, City - 400002',
      paymentMethod: 'UPI',
    ),
    Order(
      id: 'ORD003',
      customerName: 'Mike Johnson',
      customerPhone: '9876543212',
      items: [
        {'name': 'Brown Eggs', 'quantity': 2, 'price': 40.0},
        {'name': 'Whole Wheat Bread', 'quantity': 1, 'price': 30.0},
      ],
      status: OrderStatus.preparing,
      totalAmount: 110.0,
      orderDate: DateTime.now().subtract(const Duration(hours: 6)),
      deliveryAddress: '789 Pine Street, Old Town, City - 400003',
      paymentMethod: 'Card',
    ),
    Order(
      id: 'ORD004',
      customerName: 'Emma Davis',
      customerPhone: '9876543213',
      items: [
        {'name': 'Tomatoes', 'quantity': 1, 'price': 22.0},
      ],
      status: OrderStatus.outForDelivery,
      totalAmount: 22.0,
      orderDate: DateTime.now().subtract(const Duration(days: 1)),
      deliveryAddress: '321 Maple Lane, Garden District, City - 400004',
      paymentMethod: 'Cash',
    ),
    Order(
      id: 'ORD005',
      customerName: 'Alex Brown',
      customerPhone: '9876543214',
      items: [
        {'name': 'Organic Apples', 'quantity': 1, 'price': 100.0},
        {'name': 'Fresh Milk 1L', 'quantity': 2, 'price': 55.0},
      ],
      status: OrderStatus.delivered,
      totalAmount: 210.0,
      orderDate: DateTime.now().subtract(const Duration(days: 2)),
      deliveryAddress: '654 Cedar Road, Riverside, City - 400005',
      paymentMethod: 'UPI',
    ),
  ];

  List<Order> get filteredOrders {
    if (selectedFilter == 'All') return orders;
    return orders.where((order) => 
      order.status.toString().split('.').last.toLowerCase() == 
      selectedFilter.toLowerCase().replaceAll(' ', '')).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildOrderStats(),
          _buildFilterChips(),
          Expanded(child: _buildOrdersList()),
        ],
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.primary,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: const Text(
        'Orders',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.white),
          onPressed: () {
            // Search functionality
          },
        ),
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildOrderStats() {
    int pendingCount = orders.where((o) => o.status == OrderStatus.pending).length;
    int confirmedCount = orders.where((o) => o.status == OrderStatus.confirmed).length;
    int preparingCount = orders.where((o) => o.status == OrderStatus.preparing).length;
    
    return Container(
      margin: const EdgeInsets.all(16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.analytics_outlined,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Order Statistics',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF212121),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildStatCard('Pending', pendingCount, Colors.orange)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildStatCard('Confirmed', confirmedCount, Colors.blue)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildStatCard('Preparing', preparingCount, Colors.green)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, int count, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            count.toString(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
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
          children: filterOptions.map((filter) => _buildFilterChip(filter)).toList(),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String filter) {
    final isSelected = selectedFilter == filter;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(filter),
        selected: isSelected,
        onSelected: (selected) => setState(() => selectedFilter = filter),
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
  }

  Widget _buildOrdersList() {
    if (filteredOrders.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        final order = filteredOrders[index];
        return _buildOrderCard(order);
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(
              Icons.receipt_long_outlined,
              size: 60,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            selectedFilter == 'All' ? 'No orders found' : 'No ${selectedFilter.toLowerCase()} orders',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Orders will appear here when customers place them',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(Order order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            // Navigate to your existing OrderDetailScreen
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => OrderDetailScreen(), // Use your existing screen
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Order Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.id,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF212121),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          order.customerName,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildStatusChip(order.status),
                        const SizedBox(height: 4),
                        Text(
                          _formatDateTime(order.orderDate),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                // Order Items Summary
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.shopping_bag_outlined,
                            size: 16,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${order.items.length} items',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        order.items.map((item) => '${item['name']} (${item['quantity']})').join(', '),
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF212121),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Order Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.payment,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          order.paymentMethod,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '₹${order.totalAmount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(OrderStatus status) {
    Color color;
    String text;
    
    switch (status) {
      case OrderStatus.pending:
        color = Colors.orange;
        text = 'Pending';
        break;
      case OrderStatus.confirmed:
        color = Colors.blue;
        text = 'Confirmed';
        break;
      case OrderStatus.preparing:
        color = Colors.green;
        text = 'Preparing';
        break;
      case OrderStatus.outForDelivery:
        color = Colors.purple;
        text = 'Out for Delivery';
        break;
      case OrderStatus.delivered:
        color = Colors.green;
        text = 'Delivered';
        break;
      case OrderStatus.cancelled:
        color = Colors.red;
        text = 'Cancelled';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CreateOrderScreen()),
        );
      },
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      child: const Icon(Icons.add),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}

// Order Model Classes (you can move these to a separate model file)
enum OrderStatus {
  pending,
  confirmed,
  preparing,
  outForDelivery,
  delivered,
  cancelled,
}

class Order {
  final String id;
  final String customerName;
  final String customerPhone;
  final List<Map<String, dynamic>> items;
  final OrderStatus status;
  final double totalAmount;
  final DateTime orderDate;
  final String deliveryAddress;
  final String paymentMethod;

  Order({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.items,
    required this.status,
    required this.totalAmount,
    required this.orderDate,
    required this.deliveryAddress,
    required this.paymentMethod,
  });

  Order copyWith({
    String? id,
    String? customerName,
    String? customerPhone,
    List<Map<String, dynamic>>? items,
    OrderStatus? status,
    double? totalAmount,
    DateTime? orderDate,
    String? deliveryAddress,
    String? paymentMethod,
  }) {
    return Order(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      items: items ?? this.items,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      orderDate: orderDate ?? this.orderDate,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }
}
