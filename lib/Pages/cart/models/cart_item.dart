class CartItem {
  final String name;
  final String size;
  final String imageUrl;
  final double rating;
  final int originalPrice;
  final int discountedPrice;
  final String deliveryBy;

  CartItem({
    required this.name,
    required this.size,
    required this.imageUrl,
    required this.rating,
    required this.originalPrice,
    required this.discountedPrice,
    required this.deliveryBy,
  });
}

final List<CartItem> cartItems = [
  CartItem(
    name: 'I phone 14 Pro Max (Deep Purple, 256 GB)',
    size: '',
    imageUrl: 'assets/images/iphone.jpeg',
    rating: 4.1,
    originalPrice: 75960,
    discountedPrice: 49637,
    deliveryBy: 'Thu Mar 9',
  ),
  CartItem(
    name: 'ESR for iPhone 14 Pro Max Case',
    size: 'Pack of 1',
    imageUrl: 'assets/images/backcover1.jpeg',
    rating: 3.8,
    originalPrice: 2090,
    discountedPrice: 1399,
    deliveryBy: 'Mon Mar 15',
  ),
  CartItem(
    name: 'adidas Men Drogo M Running Shoe',
    size: 'Pack of 1',
    imageUrl: 'assets/images/adidas.jpg',
    rating: 3.8,
    originalPrice: 2699,
    discountedPrice: 1449,
    deliveryBy: 'Fri Feb 24',
  ),
];
