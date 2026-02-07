import 'package:flutter/material.dart';
import 'package:veggie/goods/goods_screen.dart';
import 'package:veggie/home/widgets/category_card.dart';
import 'package:veggie/home/widgets/featured_markdet.dart';
import 'package:veggie/home/widgets/fresh_arrival.dart';
import 'package:veggie/markets/markets_screen.dart';
import 'package:veggie/offers/offers_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 80,
        forceMaterialTransparency: true,
        title: Row(
          children: [
            // Location Icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.location_on,
                color: Color(0xFF00D9A5),
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            // Address Section
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'DELIVERING TO',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Text(
                        '123 Green Street, NY',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.grey[600],
                        size: 24,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          // Notification Icon
          Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.notifications_outlined,
                    color: Colors.black,
                    size: 28,
                  ),
                  onPressed: () {},
                ),
              ),
              Positioned(
                right: 14,
                top: 14,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      spreadRadius: 0,
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey[500], size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search markets or goods',
                          hintStyle: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 16,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.tune, color: Colors.blueGrey, size: 20),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Categories Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.2,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MarketsScreen(),
                      ),
                    ),
                    child: const CategoryCard(
                      title: 'Markets',
                      subtitle: 'Browse Local',
                      imagePath: 'assets/imgaes/login_image.jpg',
                      topRated: 'TOP RATED',
                      iconData: Icons.store_rounded,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LocalMarketScreen(),
                      ),
                    ),
                    child: const CategoryCard(
                      title: 'Goods',
                      subtitle: 'Fresh Items',
                      imagePath: 'assets/imgaes/login_image.jpg',
                      iconData: Icons.shopping_cart_rounded,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OffersScreen(),
                      ),
                    ),
                    child: const CategoryCard(
                      title: 'Offers',
                      subtitle: '20% OFF',
                      imagePath: 'assets/imgaes/login_image.jpg',
                      sales: '-20%',
                      iconData: Icons.local_offer_sharp,
                    ),
                  ),
                  const CategoryCard(
                    title: 'Orders',
                    subtitle: 'Track It',
                    imagePath: 'assets/imgaes/login_image.jpg',
                    iconData: Icons.shopping_bag_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Featured Markets Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Featured Markets',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'See all',
                      style: TextStyle(
                        color: Color(0xFF00D9A5),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Featured Markets List
              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    FeaturedMarket(
                      name: 'Sweet Tooth Bakery',
                      rating: '4.9',
                      delivery: '\$1.99 Delivery',
                      time: '20-30 min',
                      imagePath: 'assets/imgaes/login_image.jpg',
                      tag: 'Bakery',
                    ),
                    SizedBox(width: 12),
                    FeaturedMarket(
                      name: 'City Bio',
                      rating: '4.7',
                      delivery: 'Free Delivery',
                      time: '15-18 min',
                      imagePath: 'assets/imgaes/login_image.jpg',
                      tag: 'Organic',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Fresh Arrivals Section
              const Text(
                'Fresh Arrivals',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              // Fresh Arrivals List
              const FreshArrivalItem(
                name: 'Organic Red Apples',
                store: 'Green Valley Farm',
                price: '\$2.99',
                oldPrice: '\$5.99',
                imagePath: 'assets/imgaes/login_image.jpg',
              ),
              const SizedBox(height: 12),
              const FreshArrivalItem(
                name: 'Artisan Sourdough',
                store: 'Sweet Tooth Bakery',
                price: '\$8.50',
                imagePath: 'assets/imgaes/login_image.jpg',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
