import 'package:flutter/material.dart';
import 'package:veggie/order/widgets/info_section.dart';
import 'package:veggie/profile/widgets/logout_buton.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Profile',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ),
              InfoSection(imagePath: 'assets/imgaes/login_image.jpg'),
              Text(
                'ACCOUNT',
                style: TextStyle(color: Colors.grey, fontSize: 20),
              ),
              CustomRow(
                icon: Icons.description,
                backIcon: Icons.arrow_forward_ios,
                title: 'Orders',
              ),
              Text(
                'GENERAL',
                style: TextStyle(color: Colors.grey, fontSize: 20),
              ),
              GeneralSection(),
              Text(
                'SUPPORT',
                style: TextStyle(color: Colors.grey, fontSize: 20),
              ),
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  spacing: 8,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.lightGreenAccent.withValues(
                              alpha: .2,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Icon(Icons.help, color: Colors.green),
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Help Center',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                          ),
                        ),
                        Spacer(),
                        IconButton(
                          icon: Icon(Icons.arrow_forward_ios),
                          onPressed: () {},
                        ),
                      ],
                    ),
                    Divider(),
                    InkWell(
                      onTap: () {},
                      child: Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.lightGreenAccent.withValues(
                                alpha: .2,
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(Icons.privacy_tip, color: Colors.green),
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Privacy Policy',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                            ),
                          ),
                          Spacer(),
                          Icon(Icons.arrow_forward_ios),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              LogoutButton(),
              SizedBox(height: 10),
              Center(
                child: Text(
                  'App varsion v2.4.0',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomRow extends StatelessWidget {
  final IconData icon;
  final IconData backIcon;
  final String title;

  const CustomRow({
    super.key,
    required this.icon,
    required this.backIcon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        spacing: 8,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.lightGreenAccent.withValues(alpha: .2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: Colors.green),
              ),
              SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
              ),
              Spacer(),
              IconButton(icon: Icon(backIcon), onPressed: () {}),
            ],
          ),
          Divider(),
          // Row(
          //   children: [
          //     Container(
          //       width: 50,
          //       height: 50,
          //       decoration: BoxDecoration(
          //         color: Colors.lightGreenAccent.withValues(
          //           alpha: .2,
          //         ),
          //         borderRadius: BorderRadius.circular(15),
          //       ),
          //       child: Icon(Icons.location_on, color: Colors.green),
          //     ),
          //     SizedBox(width: 10),
          //     Text(
          //       'Saved Addresses',
          //       style: TextStyle(
          //         fontWeight: FontWeight.w500,
          //         fontSize: 20,
          //       ),
          //     ),
          //     Spacer(),
          //     IconButton(
          //       icon: Icon(Icons.arrow_forward_ios),
          //       onPressed: () {},
          //     ),
          //   ],
          // ),
          // Divider(),
          // Row(
          //   children: [
          //     Container(
          //       width: 50,
          //       height: 50,
          //       decoration: BoxDecoration(
          //         color: Colors.lightGreenAccent.withValues(
          //           alpha: .2,
          //         ),
          //         borderRadius: BorderRadius.circular(15),
          //       ),
          //       child: Icon(Icons.payment, color: Colors.green),
          //     ),
          //     SizedBox(width: 10),
          //     Text(
          //       'Payment Methods',
          //       style: TextStyle(
          //         fontWeight: FontWeight.w500,
          //         fontSize: 20,
          //       ),
          //     ),
          //     Spacer(),
          //     IconButton(
          //       icon: Icon(Icons.arrow_forward_ios),
          //       onPressed: () {},
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}

class GeneralSection extends StatefulWidget {
  const GeneralSection({super.key});

  @override
  State<GeneralSection> createState() => _GeneralSectionState();
}

class _GeneralSectionState extends State<GeneralSection> {
  bool isOn = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.lightGreenAccent.withValues(alpha: .2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(Icons.notifications, color: Colors.green),
              ),
              SizedBox(width: 10),
              Text(
                'Notifications',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
              ),
              Spacer(),
              Switch(
                value: isOn,
                // ignore: deprecated_member_use
                activeColor: Colors.white,
                activeTrackColor: Colors.green,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: Colors.grey.shade400,
                onChanged: (value) {
                  setState(() {
                    isOn = !isOn;
                  });
                },
              ),
            ],
          ),
          Divider(),
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.lightGreenAccent.withValues(alpha: .2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(Icons.language_sharp, color: Colors.green),
              ),
              SizedBox(width: 10),
              Text(
                'Languaga',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
              ),
              Spacer(),
              Text(
                'English (US)',
                style: TextStyle(color: Colors.grey, fontSize: 20),
              ),
              IconButton(icon: Icon(Icons.arrow_forward_ios), onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }
}
