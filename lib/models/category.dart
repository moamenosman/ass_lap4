class Category {
  final String id;
  final String name;
  final String imageUrl;

  Category({
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  static List<Category> getCategories() {
    return [
      Category(id: '1', name: 'Beauty', imageUrl: 'assets/images/beauty.png'),
      Category(id: '2', name: 'Fashion', imageUrl: 'assets/images/fashion.png'),
      Category(id: '3', name: 'Kids', imageUrl: 'assets/images/kids.png'),
      Category(id: '4', name: 'Mens', imageUrl: 'assets/images/mens.png'),
      Category(id: '5', name: 'Womens', imageUrl: 'assets/images/womens.png'),
    ];
  }
}