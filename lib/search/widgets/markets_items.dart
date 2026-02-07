
import 'package:flutter/material.dart';
import 'package:veggie/search/search_screen.dart';
import 'package:veggie/search/widgets/items_tab.dart';

class MarketsItemsTabs extends StatelessWidget {
  const MarketsItemsTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              width: double.infinity,
              height: 48,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.green[900],
                indicator: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                tabs: const [
                  Tab(text: 'Markets'),
                  Tab(text: 'Items'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(child: TabBarView(children: [MarketsTab(), ItemsTab()])),
        ],
      ),
    );
  }
}
