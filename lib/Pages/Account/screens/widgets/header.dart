import 'package:flutter/material.dart';

class AccountHeader extends StatelessWidget {
  const AccountHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hey! Muhammed afthab',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Text('Explore', style: TextStyle(color: Colors.white70)),
                      SizedBox(width: 4),
                      Text('Flipkart Plus',
                          style: TextStyle(fontStyle: FontStyle.italic, color: Colors.yellow)),
                      Icon(Icons.chevron_right, color: Colors.yellow, size: 16),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              Chip(
                backgroundColor: Colors.yellow[700],
                avatar: const Icon(Icons.flash_on, color: Colors.blue),
                label: const Text('711', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
