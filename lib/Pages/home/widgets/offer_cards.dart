import 'package:flutter/material.dart';

class OfferCards extends StatelessWidget {
  const OfferCards({Key? key}) : super(key: key);

  final List<Map<String, String>> offers = const [
    {
      'text': 'Iphone 16\nFrom ₹55,999',
      'img': 'assets/images/iphone16.webp',
    },
    {
      'text': 'GalaxyS24,5g\nFrom ₹40,999',
      'img': 'assets/images/newsam.webp',
    },
    {
      'text': 'Frost Free"\nFrom ₹14,490',
      'img': 'assets/images/samnew.jpg',
    },
     {
      'text': 'Acer Aspire I5"\nFrom ₹33,999',
      'img': 'assets/images/acer.jpeg',
    },
     {
      'text': 'Moto G45 5G"\nFrom ₹10,999',
      'img': 'assets/images/moto.jpeg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: SizedBox(
        height: 220, 
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: offers.length,
          separatorBuilder: (context, index) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            final offer = offers[index];
            return _buildDealCard(offer['text']!, offer['img']!);
          },
        ),
      ),
    );
  }

  Widget _buildDealCard(String text, String imgPath) => SizedBox(
    width: 140, 
    child: Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 120,
              width: 120,
              child: Image.asset(imgPath, fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    ),
  );
}

