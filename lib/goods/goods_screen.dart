// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:veggie/goods/product_card.dart';

class LocalMarketScreen extends StatefulWidget {
  const LocalMarketScreen({super.key});

  @override
  State<LocalMarketScreen> createState() => _LocalMarketScreenState();
}

class _LocalMarketScreenState extends State<LocalMarketScreen> {
  String selectedCategory = 'All';
  int cartItemCount = 2;
  double cartTotal = 4.70;

  final List<String> categories = ['All', 'Fruits', 'Vegetables', 'Bakery'];

  final List<Product> products = [
    Product(
      name: 'Organic Bananas',
      description: '1kg',
      price: 1.20,
      image: 'assets/imgaes/login_image.jpg',
      tag: 'ORGANIC',
      tagColor: Colors.green,
    ),
    Product(
      name: 'Whole Fresh Milk',
      description: '1L Bottle',
      price: 3.50,
      image: 'assets/imgaes/login_image.jpg',
    ),
    Product(
      name: 'Sourdough Bread',
      description: '500g Loaf',
      price: 5.00,
      image: 'assets/imgaes/login_image.jpg',
    ),
    Product(
      name: 'Avocado Pack',
      description: '3 pack',
      price: 4.99,
      oldPrice: 6.50,
      image: 'assets/imgaes/login_image.jpg',
      tag: 'SALE',
      tagColor: Colors.red,
      isSale: true,
    ),
    Product(
      name: 'Fresh Strawberries',
      description: '250g',
      price: 3.99,
      image: 'assets/imgaes/login_image.jpg',
    ),
    Product(
      name: 'Free Range Eggs',
      description: '12 pack',
      price: 5.99,
      image: 'assets/imgaes/login_image.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      extendBody: true,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              // color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const Expanded(
                    child: Text(
                      'Local Market',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Stack(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.shopping_cart_outlined),
                        onPressed: () {},
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Colors.greenAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Search Bar
                    Container(
                      // color: Colors.white,
                      padding: const EdgeInsets.all(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.search, color: Colors.grey),
                            SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Search for apples, milk...',
                                  border: InputBorder.none,
                                  hintStyle: TextStyle(color: Colors.grey),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Categories
                    Container(
                      // color: Colors.white,
                      padding: const EdgeInsets.only(left: 16, bottom: 16),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: categories.map((category) {
                            bool isSelected = category == selectedCategory;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedCategory = category;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Colors.green
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: isSelected
                                          ? Colors.green
                                          : Colors.grey[300]!,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      if (category != 'All')
                                        Container(
                                          width: 12,
                                          height: 12,
                                          margin: const EdgeInsets.only(
                                            right: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: _getCategoryColor(category),
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                      Text(
                                        category,
                                        style: TextStyle(
                                          // fontSize: 15,
                                          color: isSelected
                                              ? Colors.white
                                              : Colors.black87,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Products Grid
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.75,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          return ProductCard(product: products[index]);
                        },
                      ),
                    ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        color: Colors.transparent,
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.shopping_bag, color: Colors.white, size: 22),
                  const SizedBox(width: 12),
                  Text(
                    '$cartItemCount items',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              Text(
                'View Cart • \$${cartTotal.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Fruits':
        return Colors.red;
      case 'Vegetables':
        return Colors.green;
      case 'Bakery':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
