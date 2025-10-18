import 'package:flutter/material.dart';
import 'package:qykcart_shopowner/CreditScreen/CreateCreditScreen.dart';
import 'package:qykcart_shopowner/Src/AppColors.dart';
import 'CreditDetailScreen.dart';

class CreditScreen extends StatefulWidget {
  const CreditScreen({super.key});

  @override
  State<CreditScreen> createState() => _CreditScreenState();
}

class _CreditScreenState extends State<CreditScreen> {
  String selectedFilter = 'All';
  final List<String> filters = ['All', 'Pending', 'Paid', 'Overdue'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildFilterChips(),
          Expanded(child: _buildCreditList()),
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
        'Credit Management',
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

  Widget _buildFilterChips() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: filters.map((filter) => _buildFilterChip(filter)).toList(),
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

  Widget _buildCreditList() {
    final filteredCreditList = _getFilteredCreditList();
    
    if (filteredCreditList.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredCreditList.length,
      itemBuilder: (context, index) => _buildCreditCard(filteredCreditList[index]),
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
              Icons.credit_card_off,
              size: 60,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            selectedFilter == 'All' ? 'No credit records found' : 'No ${selectedFilter.toLowerCase()} credits',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Credit records will appear here',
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

  Widget _buildCreditCard(Map<String, dynamic> credit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _navigateToCreditDetail(credit),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: _getStatusColor(credit['status']).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.person_outline,
                    color: _getStatusColor(credit['status']),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        credit['customerName'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF212121),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        credit['phoneNumber'],
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Due: ${credit['dueDate']}',
                        style: TextStyle(
                          fontSize: 12,
                          color: credit['status'] == 'Overdue' ? Colors.red : Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${credit['amount'].toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    _buildStatusChip(credit['status']),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    final color = _getStatusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        status,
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
          MaterialPageRoute(builder: (context) => const CreateCreditScreen()),
        );
      },
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      child: const Icon(Icons.add),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending':
        return const Color(0xFFFF9800);
      case 'Paid':
        return const Color(0xFF4CAF50);
      case 'Overdue':
        return const Color(0xFFF44336);
      default:
        return Colors.grey;
    }
  }

  List<Map<String, dynamic>> _getFilteredCreditList() {
    final allCredits = [
      {
        'id': '1',
        'customerName': 'John Doe',
        'phoneNumber': '+91 9876543210',
        'amount': 2500.0,
        'paidAmount': 1000.0,
        'dueDate': '15/10/2025',
        'status': 'Pending',
        'daysRemaining': 13,
        'creditDate': '01/10/2025',
      },
      {
        'id': '2',
        'customerName': 'Sarah Wilson',
        'phoneNumber': '+91 9876543211',
        'amount': 1800.0,
        'paidAmount': 0.0,
        'dueDate': '10/10/2025',
        'status': 'Overdue',
        'daysRemaining': -8,
        'creditDate': '25/09/2025',
      },
      {
        'id': '3',
        'customerName': 'Mike Johnson',
        'phoneNumber': '+91 9876543212',
        'amount': 3200.0,
        'paidAmount': 1500.0,
        'dueDate': '20/10/2025',
        'status': 'Pending',
        'daysRemaining': 18,
        'creditDate': '05/10/2025',
      },
      {
        'id': '4',
        'customerName': 'Emma Davis',
        'phoneNumber': '+91 9876543213',
        'amount': 1500.0,
        'paidAmount': 1500.0,
        'dueDate': '05/10/2025',
        'status': 'Paid',
        'daysRemaining': 0,
        'creditDate': '20/09/2025',
      },
      {
        'id': '5',
        'customerName': 'Alex Brown',
        'phoneNumber': '+91 9876543214',
        'amount': 2100.0,
        'paidAmount': 500.0,
        'dueDate': '25/10/2025',
        'status': 'Pending',
        'daysRemaining': 23,
        'creditDate': '10/10/2025',
      },
    ];

    if (selectedFilter == 'All') {
      return allCredits;
    } else {
      return allCredits.where((credit) => credit['status'] == selectedFilter).toList();
    }
  }

  void _navigateToCreditDetail(Map<String, dynamic> credit) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CreditDetailScreen(credit: credit),
      ),
    );
  }
}
