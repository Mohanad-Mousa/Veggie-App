import 'package:flutter/material.dart';
import 'package:veggie/markets/widgets/category_chip.dart';
import 'package:veggie/markets/widgets/market_card.dart';
import 'package:veggie/search/widgets/category_chip.dart';

class MarketsScreen extends StatelessWidget {
  const MarketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header Section
          Container(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'DELIVERING TO',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on,
                                color: Color(0xFF00D9A5),
                                size: 20,
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                'Downtown Lofts',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Icon(Icons.keyboard_arrow_down),
                            ],
                          ),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.search),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Categories Row
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: const [
                        CategoryChipSelected(label: 'All'),
                        SizedBox(width: 12),
                        CategoryChip(
                          icon: Icons.local_grocery_store,
                          label: 'Groceries',
                          color: Colors.green,
                        ),
                        SizedBox(width: 12),
                        CategoryChip(
                          icon: Icons.local_mall,
                          label: 'Farmers Market',
                          color: Colors.orange,
                        ),
                        SizedBox(width: 12),
                        CategoryChip(
                          icon: Icons.local_pharmacy,
                          label: 'Pharmacy',
                          color: Colors.red,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Nearby Favorites Section
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: const [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Nearby Favorites',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'See all',
                      style: TextStyle(
                        color: Color(0xFF00D9A5),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                // Whole Earth Market Card
                MarketCard(
                  image: 'assets/imgaes/login_image.jpg',
                  name: 'Whole Earth Market',
                  description: 'Organic • Produce • Local',
                  rating: '4.8',
                  icon: Icons.local_shipping_outlined,
                  time: '15-25 min',
                  delivery: '\$0.99 Delivery',
                  badge: 'Free Delivery',
                  badgeColor: Colors.white,
                ),
                SizedBox(height: 16),
                // Cornerstone Bakery Card
                MarketCard(
                  image: 'assets/imgaes/login_image.jpg',
                  name: 'Cornerstone Bakery',
                  description: 'Bakery • Pastries • Coffee',
                  rating: '4.5',
                  time: '10-20 min',
                  delivery: 'Free Delivery',
                  icon: Icons.task_alt_rounded,
                  badge: 'Top Rated',
                  badgeColor: Color(0xFF00D9A5),
                  isFreeDelivery: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
