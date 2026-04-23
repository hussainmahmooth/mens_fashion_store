import '../models/product_model.dart';
import '../models/category_model.dart';

/// Mock data repository for Mahmooth fashion store
/// Ready for future Firebase integration — just swap these lists with Firestore queries
class MockData {
  MockData._();

  // ─── Categories ───────────────────────────────────────────────────────────
  // ─── Categories ───────────────────────────────────────────────────────────
  static const List<Category> categories = [
    Category(
      id: 'cat_suits',
      name: 'Suits',
      iconUrl: '',
      imageUrl: 'assets/images/categories/suits.png',
      productCount: 18,
      colorHex: '#2C3E50',
    ),
    Category(
      id: 'cat_watches',
      name: 'Watches',
      iconUrl: '',
      imageUrl: 'assets/images/categories/watches.png',
      productCount: 12,
      colorHex: '#D4AF37',
    ),
    Category(
      id: 'cat_footwear',
      name: 'Shoes',
      iconUrl: '',
      imageUrl: 'assets/images/categories/shoes.png',
      productCount: 20,
      colorHex: '#6B4226',
    ),
    Category(
      id: 'cat_shirts',
      name: 'Shirts',
      iconUrl: '',
      imageUrl: 'assets/images/categories/shirts.png',
      productCount: 24,
      colorHex: '#D4AF37',
    ),
    Category(
      id: 'cat_jackets',
      name: 'Jackets',
      iconUrl: '',
      imageUrl: 'assets/images/products/shirt_1.png', // Placeholder or use suitable local
      productCount: 15,
      colorHex: '#8B4513',
    ),
    Category(
      id: 'cat_accessories',
      name: 'Accessories',
      iconUrl: '',
      imageUrl: 'assets/images/banners/banner_3.png',
      productCount: 42,
      colorHex: '#1A6B4A',
    ),
  ];

  // ─── Banner images for home carousel ──────────────────────────────────────
  static const List<Map<String, String>> banners = [
    {
      'image': 'assets/images/banners/banner_1.png',
      'title': 'New Season\nCollection',
      'subtitle': 'Up to 30% off on selected items',
      'cta': 'Shop Now',
    },
    {
      'image': 'assets/images/banners/banner_2.png',
      'title': 'Casual\nSummer',
      'subtitle': 'Linen essentials for the modern man',
      'cta': 'Explore',
    },
    {
      'image': 'assets/images/banners/banner_3.png',
      'title': 'Premium\nAccessories',
      'subtitle': 'The finishing touches for your look',
      'cta': 'Discover',
    },
  ];

  // ─── Products ──────────────────────────────────────────────────────────────
  static final List<Product> products = [
    // ── SUITS ──
    const Product(
      id: 'p004',
      name: 'Midnight Tuxedo Suit',
      brand: 'Mahmooth Tailored',
      description:
          'Exquisitely tailored from premium wool, this tuxedo suit is the pinnacle of formal elegance. Features a peak lapel and satin finishes.',
      price: 649.99,
      originalPrice: 849.99,
      category: 'cat_suits',
      imageUrl: 'assets/images/products/tuxedo_1.png',
      additionalImages: [],
      sizes: ['48', '50', '52', '54', '56'],
      colors: ['Midnight Black'],
      rating: 4.9,
      reviewCount: 203,
      isFeatured: true,
      isBestSeller: true,
      isNew: true,
      material: '100% Wool',
      fit: 'Tailored Fit',
      stockCount: 8,
    ),
    const Product(
      id: 'p005',
      name: 'Charcoal Grey Suit',
      brand: 'Mahmooth Tailored',
      description: 'A versatile charcoal grey suit for professional settings.',
      price: 499.99,
      category: 'cat_suits',
      imageUrl: 'assets/images/products/suit_1.png',
      additionalImages: [],
      sizes: ['48', '50', '52', '54', '56'],
      colors: ['Grey'],
      rating: 4.7,
      reviewCount: 45,
      material: 'Wool Blend',
      fit: 'Slim Fit',
    ),
    
    // ── SHIRTS ──
    const Product(
      id: 'p001',
      name: 'Classic Oxford Shirt',
      brand: 'Mahmooth Essentials',
      description: 'Crafted from premium cotton, this Oxford shirt is a wardrobe cornerstone.',
      price: 89.99,
      originalPrice: 119.99,
      category: 'cat_shirts',
      imageUrl: 'assets/images/products/shirt_1.png',
      additionalImages: [],
      sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      colors: ['White', 'Light Blue'],
      rating: 4.8,
      reviewCount: 124,
      isFeatured: true,
      isBestSeller: true,
      material: '100% Cotton',
      fit: 'Classic Fit',
    ),
    
    // ── SHOES ──
    const Product(
      id: 'p008',
      name: 'Premium Leather Oxfords',
      brand: 'Mahmooth Footwear',
      description: 'Handcrafted brown leather Oxford shoes.',
      price: 189.99,
      category: 'cat_footwear',
      imageUrl: 'assets/images/products/shoes_1.png',
      additionalImages: [],
      sizes: ['40', '41', '42', '43', '44'],
      colors: ['Brown'],
      rating: 4.9,
      reviewCount: 67,
      isBestSeller: true,
      isNew: true,
      material: 'Genuine Leather',
      fit: 'True to Size',
    ),

    // ── WATCHES ──
    const Product(
      id: 'p016',
      name: 'Gold Chronograph Watch',
      brand: 'Mahmooth Time',
      description: 'A bold chronograph watch that makes a statement.',
      price: 349.99,
      category: 'cat_watches',
      imageUrl: 'assets/images/products/watch_1.png',
      additionalImages: [],
      sizes: ['One Size'],
      colors: ['Gold/Black'],
      rating: 4.8,
      reviewCount: 88,
      isFeatured: true,
      isNew: true,
      material: 'Stainless Steel',
      fit: 'One Size',
    ),
  ];

  // ─── Mock order history ────────────────────────────────────────────────────
  static final List<Map<String, dynamic>> orderHistory = [
    {
      'orderId': 'ORD-2024-001',
      'date': '15 Mar 2024',
      'status': 'Delivered',
      'total': 449.97,
      'items': 3,
    },
    {
      'orderId': 'ORD-2024-002',
      'date': '02 Feb 2024',
      'status': 'Delivered',
      'total': 649.99,
      'items': 1,
    },
    {
      'orderId': 'ORD-2024-003',
      'date': '20 Jan 2024',
      'status': 'Delivered',
      'total': 179.98,
      'items': 2,
    },
    {
      'orderId': 'ORD-2023-045',
      'date': '10 Dec 2023',
      'status': 'Delivered',
      'total': 299.99,
      'items': 1,
    },
  ];

  // ─── Helper getters ────────────────────────────────────────────────────────
  static List<Product> get featuredProducts =>
      products.where((p) => p.isFeatured).toList();

  static List<Product> get newArrivals =>
      products.where((p) => p.isNew).toList();

  static List<Product> get bestSellers =>
      products.where((p) => p.isBestSeller).toList();

  static List<Product> getByCategory(String categoryId) =>
      products.where((p) => p.category == categoryId).toList();

  static Product? getById(String id) {
    try {
      return products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}
