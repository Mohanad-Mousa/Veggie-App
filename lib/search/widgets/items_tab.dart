import 'package:flutter/material.dart';
import 'package:veggie/search/widgets/category_chip.dart';
import 'package:veggie/search/widgets/markets_tab.dart';
import 'package:veggie/search/widgets/product_item.dart';

class ItemsTab extends StatefulWidget {
  const ItemsTab({super.key});

  @override
  State<ItemsTab> createState() => _ItemsTabState();
}

class _ItemsTabState extends State<ItemsTab> {
  final List<String> filters = const [
    'Price Low to High',
    'Delivery Time',
    'Nearby',
    'New Arrivals',
    'Top Rated',
  ];

  int selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Filters Section
          // SingleChildScrollView(
          //   scrollDirection: Axis.horizontal,
          //   child: Padding(
          //     padding: const EdgeInsets.all(16.0),
          //     child: Row(
          //       spacing: 12,
          //       children: [
          //         Container(
          //           padding: const EdgeInsets.symmetric(
          //             horizontal: 20,
          //             vertical: 12,
          //           ),
          //           decoration: BoxDecoration(
          //             color: Colors.green,
          //             borderRadius: BorderRadius.circular(25),
          //           ),
          //           child: Row(
          //             mainAxisSize: MainAxisSize.min,
          //             children: const [
          //               Icon(Icons.filter_list, color: Colors.black, size: 18),
          //               SizedBox(width: 8),
          //               Text(
          //                 'Filters',
          //                 style: TextStyle(
          //                   color: Colors.black,
          //                   fontWeight: FontWeight.bold,
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ),

          //         ...filters.map((filter) {
          //           return Container(
          //             padding: const EdgeInsets.symmetric(
          //               horizontal: 20,
          //               vertical: 12,
          //             ),
          //             decoration: BoxDecoration(
          //               color: Colors.green,
          //               borderRadius: BorderRadius.circular(25),
          //             ),
          //             child: Text(
          //               filter,
          //               style: const TextStyle(
          //                 color: Colors.white,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //           );
          //         }),
          //       ],
          //     ),
          //   ),
          // ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // Filters Button
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.filter_list, color: Colors.black, size: 18),
                        SizedBox(width: 8),
                        Text(
                          'Filters',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Filters List
                  ...filters.asMap().entries.map((entry) {
                    final index = entry.key;
                    final filter = entry.value;
                    final isSelected = selectedIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.green
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          filter,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),

          // Top Results Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Top Results',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'View all',
                    style: TextStyle(color: Colors.green),
                  ),
                ),
              ],
            ),
          ),

          // Product Items
          ProductItem(
            image: 'assets/imgaes/login_image.jpg',
            name: 'Organic Bananas',
            store: 'Green Valley Market',
            distance: '1.2 mi',
            price: '\$1.20',
            originalPrice: '\$1.35',
            unit: '/lb',
            rating: '4.9',
            discount: '-10%',
          ),
          ProductItem(
            image: 'assets/imgaes/login_image.jpg',
            name: 'Almond Milk (Unsweetened)',
            store: 'Whole Foods',
            distance: '2.5 mi',
            price: '\$4.59',
            unit: '/carton',
            rating: null,
            discount: null,
          ),
          ProductItem(
            image: 'assets/imgaes/login_image.jpg',
            name: 'Artisan Sourdough',
            store: 'Local Bakery',
            distance: '0.8 mi',
            price: '\$6.00',
            unit: '/loaf',
            rating: '4.8',
            discount: null,
          ),

          // Related Markets Section
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Related Markets',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                MarketCard(
                  image: 'assets/imgaes/login_image.jpg',
                  name: 'Green Valley Market',
                  rating: '4.8',
                  delivery: '\$1.99 delivery',
                  time: '20-30 min',
                  tags: ['Organic', 'Local'],
                  badge: 'Free Delivery',
                ),
                MarketCard(
                  image: 'assets/imgaes/login_image.jpg',
                  name: 'City Central',
                  rating: '4.5',
                  delivery: 'Free',
                  time: '45-60 min',
                  tags: ['Bulk', 'Sales'],
                  badge: 'Free Delivery',
                ),
              ],
            ),
          ),

          // Did you mean Section
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Did you mean?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                CategoryChip(
                  icon: Icons.apple,
                  label: 'Fruits',
                  color: Colors.red[300]!,
                ),
                CategoryChip(
                  icon: Icons.eco,
                  label: 'Vegetables',
                  color: Colors.green[300]!,
                ),
                CategoryChip(
                  icon: Icons.breakfast_dining,
                  label: 'Dairy & Cheese',
                  color: Colors.yellow[300]!,
                ),
                CategoryChip(
                  icon: Icons.bakery_dining,
                  label: 'Bakery',
                  color: Colors.orange[300]!,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
 
