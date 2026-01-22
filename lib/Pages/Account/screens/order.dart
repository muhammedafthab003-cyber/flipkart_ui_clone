import 'package:flutter/material.dart';

class Order {
  final String status;
  final String date;
  final String title;
  final String imageUrl;

  Order({
    required this.status,
    required this.date,
    required this.title,
    required this.imageUrl,
  });
}

final List<Order> myOrders = [
  Order(status: 'Delivered', date: 'July 26, 2025', title: 'Ant Esports Km1610 Led Keyboard', imageUrl: 'assets/images/keyboard.jpeg'),
  Order(status: 'Delivered', date: 'Mar 20, 2025', title: 'I phone 14 Pro Max (Deep Purple, 256 GB)', imageUrl: 'assets/images/iphone.jpeg'),

];

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
      ),
      body: Column(
        children: [
          _buildSearchAndFilterBar(),

          Expanded(
            child: ListView.builder(
              itemCount: myOrders.length,
              itemBuilder: (context, index) {
                return _buildOrderItem(myOrders[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilterBar() {
    return Container(
      color: Colors.white,
      padding:  EdgeInsets.all(8.0),
      child: Row(
        children: [
           Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search your order here',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
           SizedBox(width: 8),
          TextButton.icon(
            icon: const Icon(Icons.filter_list),
            label: const Text('Filters'),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(Order order) {
    return Card(
      margin:  EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Padding(
        padding:  EdgeInsets.all(12.0),
        child: Row(
          children: [
            Image.asset(order.imageUrl, width: 60, height: 60),
             SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${order.status} on ${order.date}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: order.status == 'Cancelled' ? Colors.red : Colors.green,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(order.title, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}