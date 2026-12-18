
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color green = Color(0xFF16834A);
  static const Color lightGreen = Color(0xFFE8F5EC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // App Header
                Row(
                  children: [
                    const Icon(
                      Icons.shopping_basket,
                      color: green,
                      size: 30,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Axiom Food Mart',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: green,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        color: green,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Search Bar
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 10),
                      Text(
                        'Search products',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                // Categories Heading
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Categories',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'See all',
                      style: TextStyle(
                        color: green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Categories - Horizontally Scrollable
                SizedBox(
                  height: 85,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      CategoryItem(
                        icon: Icons.apple,
                        name: 'Fruits',
                      ),
                      SizedBox(width: 18),
                      CategoryItem(
                        icon: Icons.eco,
                        name: 'Vegetables',
                      ),
                      SizedBox(width: 18),
                      CategoryItem(
                        icon: Icons.set_meal,
                        name: 'Meat',
                      ),
                      SizedBox(width: 18),
                      CategoryItem(
                        icon: Icons.local_drink,
                        name: 'Dairy',
                      ),
                      SizedBox(width: 18),
                      CategoryItem(
                        icon: Icons.bakery_dining,
                        name: 'Bakery',
                      ),
                      SizedBox(width: 18),
                      CategoryItem(
                        icon: Icons.local_cafe,
                        name: 'Drinks',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Featured Products Heading
                const Text(
                  'Featured Products',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 14),

                // First Row of Products
                Row(
                  children: const [
                    Expanded(
                      child: ProductCard(
                        image: 'assets/images/apples.jpg',
                        name: 'Fresh Apples',
                        price: '₱120',
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: ProductCard(
                        image: 'assets/images/milk.jpg',
                        name: 'Fresh Milk',
                        price: '₱95',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Second Row of Products
                Row(
                  children: const [
                    Expanded(
                      child: ProductCard(
                        image: 'assets/images/bread.jpg',
                        name: 'Fresh Bread',
                        price: '₱85',
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: ProductCard(
                        image: 'assets/images/vegetables.jpg',
                        name: 'Fresh Vegetables',
                        price: '₱150',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Delivery Banner with Stack and Positioned
                Stack(
                  children: [
                    Container(
                      height: 105,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: lightGreen,
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    Positioned(
                      left: 16,
                      top: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Freshness at your doorstep!',
                            style: TextStyle(
                              color: green,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Shop fresh products every day.',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),

                    const Positioned(
                      right: 18,
                      top: 25,
                      child: Icon(
                        Icons.local_shipping,
                        color: green,
                        size: 48,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),

      // Static Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: green,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Category Widget
class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String name;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5EC),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF16834A),
            size: 21,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: const TextStyle(fontSize: 10),
        ),
      ],
    );
  }
}

// Product Card Widget
class ProductCard extends StatelessWidget {
  final String image;
  final String name;
  final String price;

  const ProductCard({
    super.key,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image with Stack
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  image,
                  height: 105,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 105,
                      width: double.infinity,
                      color: const Color(0xFFE8F5EC),
                      child: const Icon(
                        Icons.image_not_supported,
                        color: Color(0xFF16834A),
                        size: 35,
                      ),
                    );
                  },
                ),
              ),

              const Positioned(
                right: 7,
                top: 7,
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.favorite_border,
                    color: Color(0xFF16834A),
                    size: 17,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            price,
            style: const TextStyle(
              color: Color(0xFF16834A),
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 9),

          // Static View Product Button
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF16834A),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Text(
                'View Product',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
