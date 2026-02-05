class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final double rating;
  final int reviews;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.rating,
    required this.reviews,
  });

  static List<Product> getProducts() {
    return [
      Product(
        id: '1',
        name: 'Nike Air Max',
        description: 'Comfortable running shoes',
        price: 120.00,
        category: 'Fashion',
        rating: 4.5,
        reviews: 120,
      ),
      Product(
        id: '2',
        name: 'Summer Dress',
        description: 'Beautiful summer dress',
        price: 45.00,
        category: 'Womens',
        rating: 4.8,
        reviews: 89,
      ),
      Product(
        id: '3',
        name: 'Kids Toy Set',
        description: 'Educational toy set',
        price: 35.00,
        category: 'Kids',
        rating: 4.3,
        reviews: 56,
      ),
    ];
  }
}