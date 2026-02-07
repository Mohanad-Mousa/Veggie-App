import 'package:flutter/material.dart';

class PriceSection extends StatelessWidget {
  final String title;
  final String price;
  const PriceSection({super.key, required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 20, color: Colors.grey)),
        Text(
          price,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ],
    );
  }
}

