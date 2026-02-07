// import 'package:e_commerce_supabase/veggie/offers/widgets/top_image.dart';
// import 'package:flutter/material.dart';

// class OffersScreen extends StatefulWidget {
//   const OffersScreen({super.key});

//   @override
//   State<OffersScreen> createState() => _OffersScreenState();
// }

// class _OffersScreenState extends State<OffersScreen> {
//   final List<String> filters = const [
//     "All offers",
//     "Vegetables",
//     "Fruits",
//     "Dry Fruits",
//     "Nuts",
//     "Fresh Cuts",
//   ];

//   int selectedIndex = 0;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         forceMaterialTransparency: true,

//         title: const Text(
//           "Offers",
//           style: TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.bold,
//             fontSize: 24,
//           ),
//         ),
//         centerTitle: true,
//         actions: [
//           Container(
//             padding: const EdgeInsets.only(right: 8),
//             decoration: BoxDecoration(
//               color: Colors.grey[100],
//               shape: BoxShape.circle,
//             ),
//             child: IconButton(
//               onPressed: () {},
//               icon: const Icon(Icons.tune, color: Colors.black, size: 25),
//             ),
//           ),
//         ],
//       ),
//       backgroundColor: Colors.grey[100],
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: SingleChildScrollView(
//             child: Column(
//               spacing: 16,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   height: 180,
//                   child: SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       spacing: 16,
//                       children: [
//                         const TopImage(),
//                         const TopImage(),
//                         const TopImage(),
//                       ],
//                     ),
//                   ),
//                 ),
//                 // filter chips
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     spacing: 12,
//                     children: [
//                       ...filters.asMap().entries.map((entry) {
//                         final index = entry.key;
//                         final filter = entry.value;
//                         final isSelected = selectedIndex == index;
//                         return GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               selectedIndex = index;
//                             });
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 20,
//                               vertical: 12,
//                             ),
//                             decoration: BoxDecoration(
//                               color: isSelected
//                                   ? Colors.greenAccent.shade400
//                                   : Colors.white,
//                               borderRadius: BorderRadius.circular(25),
//                             ),
//                             child: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Icon(
//                                   Icons.filter_list,
//                                   color: Colors.black,
//                                   size: 18,
//                                 ),
//                                 SizedBox(width: 8),
//                                 Text(
//                                   filter,
//                                   style: TextStyle(
//                                     color: Colors.black,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       }),
//                     ],
//                   ),
//                 ),
//                 // hot deals section
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       "Hot Deals Near You",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     TextButton(
//                       onPressed: () {},
//                       child: Text(
//                         'See all',
//                         style: TextStyle(
//                           color: Colors.greenAccent.shade400,
//                           fontSize: 14,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 // product card
//                 _buildMarketCard(
//                   image: "assets/imgaes/login_image.jpg",
//                   name: "Fresh Vegetables",
//                   description: "Organic vegetables from local farms",
//                   rating: "4.8",
//                   time: "15-25 min",
//                   delivery: "\$0.99 Delivery",
//                   badge: "30% OFF",
//                   badgeColor: Colors.white,
//                   icon: Icons.local_shipping,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// Widget _buildMarketCard({
//   required String image,
//   required String name,
//   required String description,
//   required String rating,
//   required String time,
//   required String delivery,
//   required String badge,
//   required Color badgeColor,
//   required IconData icon,
// }) {
//   return Container(
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(12),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withValues(alpha: 0.05),
//           blurRadius: 10,
//           offset: Offset(0, 2),
//         ),
//       ],
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Stack(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
//               child: Image.asset(
//                 image,
//                 height: 180,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//             ),
//             Positioned(
//               top: 12,
//               left: 12,
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                 decoration: BoxDecoration(
//                   color: Colors.greenAccent.shade400,
//                   borderRadius: BorderRadius.circular(7),
//                 ),
//                 child: Row(
//                   children: [
//                     Text(
//                       badge,
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                         color: badgeColor == Colors.white
//                             ? Colors.black
//                             : Colors.black,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//         Padding(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     name,
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       // color: Colors.black,
//                     ),
//                   ),
//                   IconButton(
//                     onPressed: () {},
//                     icon: Icon(Icons.favorite, size: 25, color: Colors.grey),
//                   ),
//                 ],
//               ),
//               Text(
//                 description,
//                 style: TextStyle(color: Colors.grey[600], fontSize: 14),
//               ),
//               SizedBox(height: 12),
//               Row(
//                 children: [
//                   Text(
//                     "\$4.99",
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(width: 10),
//                   Text(
//                     "\$7.55",
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontSize: 14,
//                       decoration: TextDecoration.lineThrough,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 12),
//               SizedBox(
//                 width: double.infinity,
//                 height: 45,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     // main color of whole app
//                     backgroundColor: Colors.greenAccent.shade400,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   onPressed: () {},
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(
//                         Icons.add_shopping_cart_outlined,
//                         color: Colors.black,
//                         size: 22,
//                       ),
//                       SizedBox(width: 8),
//                       Text(
//                         "Add to Cart",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:veggie/offers/widgets/top_image.dart';

import 'widgets/offer_product.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
  final List<String> filters = const [
    "All offers",
    "Vegetables",
    "Fruits",
    "Dry Fruits",
    "Nuts",
    "Fresh Cuts",
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: const Text(
          "Offers",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        actions: [
          Container(
            padding: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.tune, color: Colors.black, size: 25),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 180,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 16,
                      children: const [TopImage(), TopImage(), TopImage()],
                    ),
                  ),
                ),
                // filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: 12,
                    children: [
                      ...filters.asMap().entries.map((entry) {
                        final index = entry.key;
                        final filter = entry.value;
                        final isSelected = selectedIndex == index;
                        return FilterChip(
                          label: filter,
                          isSelected: isSelected,
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        );
                      }),
                    ],
                  ),
                ),
                // hot deals section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Hot Deals Near You",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'See all',
                        style: TextStyle(
                          color: Colors.greenAccent.shade400,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                // product card
                const OfferProductCard(
                  image: "assets/imgaes/login_image.jpg",
                  name: "Fresh Vegetables",
                  description: "Organic vegetables from local farms",
                  rating: "4.8",
                  time: "15-25 min",
                  delivery: "\$0.99 Delivery",
                  badge: "30% OFF",
                  badgeColor: Colors.white,
                  icon: Icons.local_shipping,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.greenAccent.shade400 : Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.filter_list, color: Colors.black, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
