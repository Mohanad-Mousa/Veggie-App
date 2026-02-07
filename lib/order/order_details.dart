import 'package:flutter/material.dart';

import 'package:veggie/order/widgets/info_section.dart';
import 'package:veggie/order/widgets/oder_item.dart';
import 'package:veggie/order/widgets/price_order.dart';
import 'package:veggie/order/widgets/status_section.dart';
import 'package:veggie/order/widgets/track_button.dart';

class OrderDetails extends StatelessWidget {
  const OrderDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text(
          'Order Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Order #2263225',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                ),
              ),
              Center(
                child: Text(
                  'oct 24,2023 at 2:30 pm',
                  style: TextStyle(color: Colors.grey, fontSize: 20),
                ),
              ),

              StatusSection(),
              InfoSection(imagePath: 'assets/imgaes/login_image.jpg'),
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(20),
                child: Image.asset(
                  'assets/imgaes/map.png',
                  width: double.infinity,
                  height: 160,
                  fit: BoxFit.cover,
                ),
              ),
              Column(
                spacing: 20,
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Order Item',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  ),

                  OrderItem(textName: 'mohanad', price: '\$13.50'),
                  OrderItem(textName: 'atef', price: '12.50'),
                  OrderItem(textName: 'mousa', price: '15.00'),
                  Divider(),
                  PriceSection(title: 'subtotal', price: '\$19.00'),
                  PriceSection(title: 'delivary fee', price: '\$3.50'),
                  PriceSection(title: 'tax', price: '\$1.90'),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        '\$24.40',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                        ),
                      ),
                    ],
                  ),
                  Divider(),
                  TrackButton(),
                  SizedBox(height: 30),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
