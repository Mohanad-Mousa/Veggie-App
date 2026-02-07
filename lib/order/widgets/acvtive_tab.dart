import 'package:flutter/material.dart';
import 'package:veggie/order/order_details.dart';

class ActiveTab extends StatelessWidget {
  const ActiveTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(15),
            color: Colors.white,

            // height: 300,
            child: Column(
              spacing: 20,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(35),
                        color: Colors.green.withValues(alpha: .3),
                      ),
                      child: Icon(Icons.car_crash_rounded, color: Colors.green),
                    ),
                    SizedBox(width: 15),
                    Text(
                      'ON THE WAY',
                      style: TextStyle(color: Colors.green, fontSize: 18),
                    ),
                    Spacer(),
                    Text('#226322', style: TextStyle(color: Colors.grey)),
                  ],
                ),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        'assets/imgaes/login_image.jpg',
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5,
                      children: [
                        Text(
                          'Whoole Food Market',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          // maxLines: 2,
                          // overflow: TextOverflow.ellipsis,
                          '3 Items: Bananas , milk , bread',
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                        Text(
                          '\$24.50',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage('assets/imgaes/login_image.jpg'),
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5,
                      children: [
                        Text(
                          'Whoole Food Market',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          // maxLines: 2,
                          // overflow: TextOverflow.ellipsis,
                          '3 Items: Bananas , milk , bread',
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                        Text(
                          '\$24.50',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Divider(color: Colors.grey),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 60,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.book_outlined, color: Colors.black),
                              SizedBox(width: 10),
                              Text(
                                'Track Order',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.withValues(alpha: .3),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Icon(Icons.message),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(15),
            color: Colors.white,
            width: double.infinity,
            // height: 300,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 20,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(35),
                        color: Colors.red.withValues(alpha: .3),
                      ),
                      child: Icon(Icons.pending_outlined, color: Colors.red),
                    ),
                    SizedBox(width: 15),
                    Text(
                      'ON THE WAY',
                      style: TextStyle(color: Colors.red, fontSize: 18),
                    ),
                    Spacer(),
                    Text('#226322', style: TextStyle(color: Colors.grey)),
                  ],
                ),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        'assets/imgaes/login_image.jpg',
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5,
                      children: [
                        Text(
                          'Whoole Food Market',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          // maxLines: 2,
                          // overflow: TextOverflow.ellipsis,
                          '3 Items: Bananas , milk , bread',
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                        Text(
                          '\$24.50',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Divider(color: Colors.grey),
                SizedBox(
                  height: 60,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => OrderDetails()),
                      );
                    },
                    child: Text(
                      'View Details',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

