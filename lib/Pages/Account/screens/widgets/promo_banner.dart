import 'package:flutter/material.dart';

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Image.asset('assets/images/account.jpeg'),
          ListTile(
            title: const Text('Level Up and win rewards worth Rs.10000'),
            subtitle: const Text('Only 1 more tasks to complete this level'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          )
        ],
      ),
    );
  }
}
