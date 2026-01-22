import 'package:flutter/material.dart';

import '../models/product.dart';
import '../widgets/app_bar.dart';
import '../widgets/promo_banner.dart';
import '../widgets/services_icons.dart';
import '../widgets/offer_cards.dart';
import '../widgets/recently_viewed.dart';
import '../widgets/product_list.dart';

class FlipkartHomeScreen extends StatefulWidget {
  const FlipkartHomeScreen({super.key});

  @override
  State<FlipkartHomeScreen> createState() => _FlipkartHomeScreenState();
}

class _FlipkartHomeScreenState extends State<FlipkartHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Column(
        children: [
          
          SizedBox(
            width: double.infinity,
            child: CustomAppBar(), 
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PromoBanner(),
                   ServicesIcons(),
                   OfferCards(),
                   RecentlyViewed(),
                  ProductList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

















