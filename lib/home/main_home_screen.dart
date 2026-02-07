

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:veggie/cart/cart_screen.dart';
import 'package:veggie/nav_bar/cubit/nav_bar_cubit.dart';
import '../nav_bar/cubit/nav_bar_state.dart';

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NavBarCubit(),
      child: BlocBuilder<NavBarCubit, NavBarState>(
        builder: (context, state) {
          NavBarCubit cubit = context.read<NavBarCubit>();
          PersistentTabController controller = PersistentTabController(
            initialIndex: state.currentIndex,
          );
          return PersistentTabView(
            context,
            controller: controller,
            screens: cubit.pages,
            items: _navBarsItems(context),
            onItemSelected: (index) {
              context.read<NavBarCubit>().changeTab(index);
            },
            confineToSafeArea: true,
            backgroundColor: Colors.white,
            handleAndroidBackButtonPress: true,
            resizeToAvoidBottomInset: true,
            stateManagement: false,
            hideNavigationBarWhenKeyboardAppears: true,
            padding: const EdgeInsets.only(top: 8),
            isVisible: true,
            animationSettings: const NavBarAnimationSettings(
              navBarItemAnimation: ItemAnimationSettings(
                duration: Duration(milliseconds: 400),
                curve: Curves.ease,
              ),
              screenTransitionAnimation: ScreenTransitionAnimationSettings(
                animateTabTransition: true,
                duration: Duration(milliseconds: 200),
                screenTransitionAnimationType:
                    ScreenTransitionAnimationType.fadeIn,
              ),
            ),
            navBarStyle: NavBarStyle.style15,
            decoration: NavBarDecoration(
              borderRadius: BorderRadius.circular(0),
              colorBehindNavBar: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha((0.3 * 255).toInt()),
                  spreadRadius: 0,
                  blurRadius: 10,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  List<PersistentBottomNavBarItem> _navBarsItems(BuildContext mainContext) {
    return [
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.home),
        title: ("Home"),
        activeColorPrimary: const Color(0xFF00D9A5),
        inactiveColorPrimary: Colors.grey,
        textStyle: const TextStyle(fontSize: 12),
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.search),
        title: ("Search"),
        activeColorPrimary: const Color(0xFF00D9A5),
        inactiveColorPrimary: Colors.grey,
        textStyle: const TextStyle(fontSize: 12),
      ),
      PersistentBottomNavBarItem(
        icon: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF00D9A5),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.shopping_basket,
            color: Colors.white,
            size: 28,
          ),
        ),
        title: (""),
        activeColorPrimary: const Color(0xFF00D9A5),
        inactiveColorPrimary: const Color(0xFF00D9A5),
        onPressed: (_) {
          Navigator.of(
            mainContext,
          ).push(MaterialPageRoute(builder: (context) => const CartScreen()));
        },
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.receipt_long),
        title: ("Orders"),
        activeColorPrimary: const Color(0xFF00D9A5),
        inactiveColorPrimary: Colors.grey,
        textStyle: const TextStyle(fontSize: 12),
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.person),
        title: ("Profile"),
        activeColorPrimary: const Color(0xFF00D9A5),
        inactiveColorPrimary: Colors.grey,
        textStyle: const TextStyle(fontSize: 12),
      ),
    ];
  }
}
