import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../colors.dart';
import '../home.dart';
import 'search_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import '../model.dart';
import '../providers/cart_provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  List<ProductModel> allProducts = [
    ProductModel(
      name: "iPhone 15 Pro",
      image: "assets/electronics/iphone_15_pro.png",
      price: "999.99",
      rate: "4.8",
      rateCount: "1543",
    ),
    ProductModel(
      name: "Samsung Galaxy S24",
      image: "assets/electronics/samsung_galaxy_s24.png",
      price: "849.99",
      rate: "4.7",
      rateCount: "1289",
    ),
    ProductModel(
      name: "MacBook Pro M3",
      image: "assets/electronics/macbook_pro_m3.png",
      price: "1999.99",
      rate: "4.9",
      rateCount: "2341",
    ),
    ProductModel(
      name: "iPad Air",
      image: "assets/electronics/ipad_air.png",
      price: "599.99",
      rate: "4.6",
      rateCount: "987",
    ),
    ProductModel(
      name: "Sony WH-1000XM5",
      image: "assets/electronics/sony_headphones.png",
      price: "399.99",
      rate: "4.8",
      rateCount: "1876",
    ),
    ProductModel(
      name: "AirPods Pro 2",
      image: "assets/electronics/airpods_pro_2.png",
      price: "249.99",
      rate: "4.7",
      rateCount: "2154",
    ),
    ProductModel(
      name: "Samsung 55\" 4K TV",
      image: "assets/electronics/samsung_tv.png",
      price: "799.99",
      rate: "4.6",
      rateCount: "876",
    ),
    ProductModel(
      name: "Gaming Laptop",
      image: "assets/electronics/gaming_laptop.png",
      price: "1499.99",
      rate: "4.8",
      rateCount: "1432",
    ),
  ];

  List<Widget> get _screens => [
    Home(),
    SearchScreen(allProducts: allProducts),
    Consumer<CartProvider>(
      builder: (context, cart, child) {
        return CartScreen(cartItems: cart.items.keys.toList());
      },
    ),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 10,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey,
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search_outlined),
              activeIcon: Icon(Icons.search),
              label: 'البحث',
            ),
            BottomNavigationBarItem(
              icon: Consumer<CartProvider>(
                builder: (context, cart, child) {
                  return Stack(
                    children: [
                      Icon(Icons.shopping_cart_outlined),
                      if (cart.totalQuantity > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            constraints: BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Text(
                              cart.totalQuantity.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              activeIcon: Consumer<CartProvider>(
                builder: (context, cart, child) {
                  return Stack(
                    children: [
                      Icon(Icons.shopping_cart),
                      if (cart.totalQuantity > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            constraints: BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Text(
                              cart.totalQuantity.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              label: 'السلة',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'الملف الشخصي',
            ),
          ],
        ),
      ),
    );
  }
}
