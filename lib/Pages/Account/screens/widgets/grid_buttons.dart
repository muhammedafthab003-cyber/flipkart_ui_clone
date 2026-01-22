import 'package:flutter/material.dart';
import '../order.dart';  

class AccountGridButtons extends StatelessWidget {
  final VoidCallback onOrderPressed;
  const AccountGridButtons({super.key, required this.onOrderPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.shopping_bag_outlined, color: Colors.blue),
                  label: const Text('Orders', style: TextStyle(color: Colors.black87)),
                  onPressed: onOrderPressed,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(child: _buildOutlinedButton(Icons.favorite_border, 'Wishlist')),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: _buildOutlinedButton(Icons.card_giftcard, 'Coupons')),
              const SizedBox(width: 8),
              Expanded(child: _buildOutlinedButton(Icons.headset_mic_outlined, 'Help Center')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOutlinedButton(IconData icon, String label) {
    return OutlinedButton.icon(
      icon: Icon(icon, color: Colors.blue),
      label: Text(label, style: const TextStyle(color: Colors.black87)),
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Colors.grey.shade300),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }
}

