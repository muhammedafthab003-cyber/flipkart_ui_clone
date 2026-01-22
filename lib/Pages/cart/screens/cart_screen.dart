import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../widgets/cart_item_widget.dart';
import '../widgets/delivery_address_widget.dart';
import '../widgets/place_order_bar.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Cart'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Flipkart (6)'),
              Tab(text: 'Grocery'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              children: [
                const DeliveryAddressWidget(),
                const Divider(),
                ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    return CartItemWidget(item: cartItems[index]);
                  },
                  separatorBuilder: (context, index) =>
                      const Divider(thickness: 4, color: Color(0xFFF1F3F6)),
                ),
              ],
            ),
            const Center(child: Text('Grocery Cart is empty')),
          ],
        ),
        bottomNavigationBar: const PlaceOrderBar(),
      ),
    );
  }
}
