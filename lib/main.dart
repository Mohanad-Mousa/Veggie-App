import 'package:flutter/material.dart';
import 'package:veggie/auth/login_screen.dart';

void main() {
  runApp(Veggie());
}

class Veggie extends StatelessWidget {
  const Veggie({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: Colors.transparent,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
