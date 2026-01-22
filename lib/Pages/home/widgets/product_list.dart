import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductList extends StatelessWidget {
  ProductList({Key? key}) : super(key: key);

  final List<Product> sampleProducts = [
    Product(
      imageUrl: 'assets/images/product1.jpeg',
      name: 'Lenovo Yoga Slim 7',
      price: '₹1,25,890',
      offerPrice: '₹86,490',
      offerPercent: 31,
    ),
    Product(
      imageUrl: 'assets/images/product2.jpeg',
      name: 'Razer Barracuda Headset',
      price: '₹21,999',
      offerPrice: '₹13,750',
      offerPercent: 14,
    ),
    Product(
      imageUrl: 'assets/images/product3.jpeg',
      name: 'Ergonomic Gaming Chair',
      price: '₹23,990',
      offerPrice: '₹9,989',
      offerPercent: 33,
    ),
    Product(
      imageUrl: 'assets/images/product4.jpeg',
      name: 'RisoPhy Wireless Gaming Mouse',
      price: '₹1,390',
      offerPrice: '₹499',
      offerPercent: 41,
    ),
    Product(
      imageUrl: 'assets/images/product5.jpeg',
      name: 'CHIST Gaming Desktop PC',
      price: '₹98,500',
      offerPrice: '₹56,000',
      offerPercent: 43,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Featured Products',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
         SizedBox(height: 10),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: sampleProducts.length,
          itemBuilder: (_, i) {
            final p = sampleProducts[i];
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin:  EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding:  EdgeInsets.all(10),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius:  BorderRadius.horizontal(
                        left: Radius.circular(8),
                      ),
                      child: Image.asset(
                        p.imageUrl,
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
                    ),
                     SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style:  TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                           SizedBox(height: 7),
                          Row(
                            children: [
                              Text(
                                p.offerPrice,
                                style:  TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                               SizedBox(width: 7),
                              Text(
                                p.price,
                                style:  TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                ),
                              ),
                               SizedBox(width: 7),
                              Container(
                                padding:  EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red[50],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  "-${p.offerPercent}%",
                                  style:  TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                           SizedBox(height: 5),
                          Text(
                            "Free Delivery",
                            style: TextStyle(
                              color: Colors.blue[800],
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                           SizedBox(height: 8),
                          SizedBox(
                            width: 130,
                            child: ElevatedButton.icon(
                              icon:  Icon(
                                Icons.add_shopping_cart,
                                size: 16,
                              ),
                              label:  Text(
                                "Add to Cart",
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:  Color(0xFF2874F0),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                padding:  EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                              ),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (_, __) => const SizedBox(height: 8),
        ),
         SizedBox(height: 20),
      ],
    );
  }
}
