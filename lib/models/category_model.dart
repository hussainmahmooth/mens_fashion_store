/// Category model for product categorization
class Category {
  final String id;
  final String name;
  final String iconUrl;
  final String imageUrl;
  final int productCount;
  final String colorHex;

  const Category({
    required this.id,
    required this.name,
    required this.iconUrl,
    required this.imageUrl,
    this.productCount = 0,
    this.colorHex = '#D4AF37',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'iconUrl': iconUrl,
      'imageUrl': imageUrl,
      'productCount': productCount,
      'colorHex': colorHex,
    };
  }
}
