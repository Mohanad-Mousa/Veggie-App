import 'package:flutter/material.dart';
import 'package:veggie/order/widgets/acvtive_tab.dart';
import 'package:veggie/order/widgets/history_tab.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: 2,
        child: Column(
          spacing: 20,
          children: [
            Text(
              'My orders',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: TabBar(tabs: [Text('Active'), Text('History')]),
            ),
            Expanded(child: TabBarView(children: [ActiveTab(), HistoryTab()])),
          ],
        ),
      ),
    );
  }
}
