import 'package:flutter/material.dart';

class OrderItem extends StatelessWidget {
  final String textName;
  final String price;
  const OrderItem({super.key, required this.textName, required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(20),
          child: Image.asset(
            'assets/imgaes/login_image.jpg',
            width: 80,
            height: 80,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 5,
          children: [
            Text(
              textName,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Text(
              'Extra Cheese , No onions',
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.blueAccent.withValues(alpha: .3),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  'x1',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
        Spacer(),
        Text(
          price,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ],
    );
  }
}


