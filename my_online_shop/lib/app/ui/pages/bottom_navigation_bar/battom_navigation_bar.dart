import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_online_shop/app/controllers/main_controller.dart';
import 'package:my_online_shop/app/ui/pages/home_page/home_page.dart';
import 'package:my_online_shop/app/ui/pages/profile_page/profile_page.dart';

import '../../global_widgets/exit_alart_dialog.dart';
import '../cart_page/cart_page.dart';

import '../fevorit_page/fevorit_page.dart';

class BattomNavigationBar extends StatefulWidget {
  const BattomNavigationBar({super.key});

  @override
  State<BattomNavigationBar> createState() => _BattomNavigationBarState();
}

class _BattomNavigationBarState extends State<BattomNavigationBar> {
  final controller = Get.put(MainController());
  final List<Widget> _pages = <Widget>[
    HomePage(),
    FevoritPage(),
    CartPage(),
    ProfilePage(),
  ];
  int _selectedIndex = 0; // Initialize the selected index
  void appedItems(int index) {
    setState(() {
      _selectedIndex = index; // Update the selected index
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        // showUnselectedLabels: true,
        // showSelectedLabels: true,
        // iconSize: 30,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                Icon(Icons.favorite),
                Positioned(
                  right: -2,
                  top: -5,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Obx(
                      () => Text(
                        controller.favoriteItems.length.toString(),
                        style: TextStyle(color: Colors.black, fontSize: 12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            label: 'fevorite',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                Icon(Icons.shopping_cart),
                Positioned(
                  right: -2,
                  top: -5,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Obx(
                      () => Text(
                        controller.cartItems.length.toString(),
                        style: TextStyle(color: Colors.black, fontSize: 12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: _selectedIndex, // Set the initial index
        onTap: appedItems, // Update the selected index on tap
      ),
      body: PopScope(
        canPop: false,
        // ignore: deprecated_member_use
        onPopInvoked: (didPop) => exitAlartDialog(context),
        child: _pages[_selectedIndex],
      ), // Display the selected page
    );
  }
}
