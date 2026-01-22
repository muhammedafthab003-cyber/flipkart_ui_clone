import 'package:flutter/material.dart';

class ServicesIcons extends StatelessWidget {
  const ServicesIcons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildIconColumn(Icons.flash_on, 'SuperCoin'),
          _buildIconColumn(Icons.receipt, 'Coupons'),
          _buildIconColumn(Icons.add_circle, 'Plus'),
          _buildIconColumn(Icons.credit_card, 'Credit'),
          _buildIconColumn(Icons.people, 'Group Buy'),
        ],
      ),
    );
  }

  Widget _buildIconColumn(IconData icon, String label) => Column(
        children: [
          CircleAvatar(radius: 25, backgroundColor: Colors.lightBlue[50], child: Icon(icon, color: Colors.blue[800])),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      );
}


