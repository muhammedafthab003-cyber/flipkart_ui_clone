import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class PromoBanner extends StatelessWidget {
  final List<String> bannerImages = [
    'assets/images/newflip.webp',
    'assets/images/offt.webp',
    'assets/images/bannernew.webp',
    'assets/images/nothing.webp'
  ];

  PromoBanner({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 180,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.9,
        aspectRatio: 16 / 9,
        autoPlayCurve: Curves.fastOutSlowIn,
        autoPlayInterval:  Duration(seconds: 3),
        autoPlayAnimationDuration:  Duration(milliseconds: 800),
      ),
      items: bannerImages
          .map(
            (path) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(path, fit: BoxFit.cover, width: double.infinity),
            ),
          )
          .toList(),
    );
  }
}


