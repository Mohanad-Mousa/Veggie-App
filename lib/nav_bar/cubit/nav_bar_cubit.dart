import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:veggie/cart/cart_screen.dart';
import 'package:veggie/home/home_screen.dart';
import 'package:veggie/order/orders_screen.dart';

import 'package:veggie/profile/profile_screen.dart';
import 'package:veggie/search/search_screen.dart';
import 'nav_bar_state.dart';

class NavBarCubit extends Cubit<NavBarState> {
  NavBarCubit() : super(const NavBarState());

  void changeTab(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  List<Widget> get pages => [
    const HomeScreen(),
    const SearchScreen(),
    const CartScreen(),
    const OrdersScreen(),
    const ProfileScreen(),
  ];
}
