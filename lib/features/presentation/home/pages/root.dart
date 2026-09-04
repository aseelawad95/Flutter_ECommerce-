import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/presentation/cart/pages/cart_page.dart';
import 'package:kashop/features/presentation/home/pages/home_page.dart';
import 'package:kashop/features/presentation/order/pages/order_page.dart';
import 'package:kashop/features/presentation/profile/pages/profile_page.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late PageController controller;
  late List<Widget> screens ;
  int currentPage =0;
  @override
  void initState() {
    screens  = [
    HomePage(),
    CartPage(),
    OrdersPage(),
    ProfilePage()
  ];


    controller = PageController(initialPage: currentPage);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: PageView(
          physics: NeverScrollableScrollPhysics(),
          controller: controller,
          children: screens,
        
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primaryColor,
          unselectedItemColor: AppColors.textColor,
          currentIndex: currentPage,
          onTap: (index) {
            setState(() {
              currentPage=index;
            });
            controller.jumpToPage(index);
          },
          
        type: BottomNavigationBarType.fixed,
          items: [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.home),label: 'Home',),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.cart),label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.local_restaurant_outlined),label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.profile_circled),label: 'Profile'),
        ]),
      ),
    );
    
  }
}