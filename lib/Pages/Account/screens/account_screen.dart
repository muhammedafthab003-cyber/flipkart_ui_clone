import 'package:flutter/material.dart';
import 'widgets/header.dart';
import 'widgets/grid_buttons.dart';
import 'widgets/promo_banner.dart';
import 'widgets/section_header.dart';
import 'widgets/list_tile_item.dart';
import 'order.dart'; 
import '../../login/login_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AccountHeader(),
            AccountGridButtons(onOrderPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MyOrdersScreen()),
              );
            }),
            const SizedBox(height: 10),
            SectionHeader(title: 'Credit Options'),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  ListTileItem(
                    iconData: Icons.calendar_today,
                    title: 'Flipkart Pay Later',
                    subtitle: 'Complete application & get ₹500* gift card',
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTileItem(
                    iconData: Icons.credit_card,
                    title: 'Flipkart Axis Bank Credit Card',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const PromoBanner(),
            const SizedBox(height: 10),
            SectionHeader(title: 'Account Settings'),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  ListTileItem(
                    iconData: Icons.person_outline,
                    title: 'Edit Profile',
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTileItem(
                    iconData: Icons.language,
                    title: 'Select Language',
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTileItem(
                    iconData: Icons.notifications_outlined,
                    title: 'Notification Settings',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Logged out successfully')),
                  );
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                    (route) => false,
                  );
                },
                child: const Text('Log Out'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 12),
                  backgroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}



