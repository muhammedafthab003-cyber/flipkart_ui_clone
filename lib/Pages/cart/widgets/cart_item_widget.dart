import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartItemWidget extends StatelessWidget {
  final CartItem item;
  const CartItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(item.imageUrl, width: 80, height: 80),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('Size: ${item.size}'),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.green, size: 16),
                        Text('${item.rating}'),
                      ],
                    ),
                    Row(
                      children: [
                        Text('₹${item.discountedPrice}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 8),
                        Text('₹${item.originalPrice}', style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey)),
                        const SizedBox(width: 8),
                        Text('${((item.originalPrice - item.discountedPrice) / item.originalPrice * 100).toStringAsFixed(0)}% off', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const Text('4 offers applied • 2 offers available', style: TextStyle(color: Colors.green, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(4)
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<int>(
                    value: 1,
                    items: [1, 2, 3, 4, 5].map((int value) {
                      return DropdownMenuItem<int>(
                        value: value,
                        child: Text('Qty: $value'),
                      );
                    }).toList(),
                    onChanged: (newValue) {},
                  ),
                ),
              ),
              const Spacer(),
              TextButton.icon(
                icon: const Icon(Icons.bookmark_border, size: 20),
                label: const Text('Save for later'),
                onPressed: () {},
              ),
              TextButton.icon(
                icon: const Icon(Icons.delete_outline, size: 20),
                label: const Text('Remove'),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
