import 'package:flutter/material.dart';
import '../cart/global_data.dart';
import '../checkout/checkout_screen.dart';
import '../home/home_screen.dart';
import '../home/profile_screen.dart';

import '../product/men_screen.dart';
import '../product/women_screen.dart';
import '../product/kids_screen.dart';
import '../product/accessories_screen.dart';
import '../product/newarrivals_screen.dart';



class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int selectedIndex = 3; 

  void removeItem(int index) {
    setState(() {
      globalCart.removeAt(index);
    });
  }

  int getTotal() {
    int total = 0;
    for (var item in globalCart) {
      int quantity = item["quantity"] ?? 1;
      int price = item["price"];
      total += price * quantity;
    }
    return total;
  }

  void navigate(int i) {
    if (i == selectedIndex) return;

    if (i == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else if (i == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CheckoutScreen()),
      );
    } else if (i == 2) {
      showMenuOverlay();
    } else if (i == 3) {
      setState(() => selectedIndex = 3);
    } else if (i == 4) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ProfileScreen()),
      );
    }
  }

  void showMenuOverlay() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Categories",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
               buildMenuItem(Icons.new_releases, "New Arrivals", const NewArrivalsScreen()),
               buildMenuItem(Icons.male, "Men", const MenCategoryPage()),
buildMenuItem(Icons.female, "Women", const WomenCategoryPage()),
buildMenuItem(Icons.child_care, "Kids", const KidsCategoryPage()),
buildMenuItem(Icons.watch, "Accessories", const AccessoriesCategoryPage()),

            ],
          ),
        );
      },
    );
  }
Widget buildMenuItem(
  IconData icon,
  String title,
  Widget page,
) {
  return ListTile(
    leading: Icon(icon, color: Colors.brown),
    title: Text(title),
    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    onTap: () {
      Navigator.pop(context); // close bottom sheet first

      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => page),
      );
    },
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EDED),

    
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text("🛒 My Cart"),
        centerTitle: true,
      ),

    
      body: globalCart.isEmpty
          ? const Center(
              child: Text(
                "Your cart is empty",
                style: TextStyle(color: Colors.grey),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: globalCart.length,
                    itemBuilder: (context, index) {
                      final item = globalCart[index];

                      int quantity = item["quantity"] ?? 1;
                      int price = item["price"];
                      int itemTotal = price * quantity;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundImage: AssetImage(item["image"]),
                            ),
                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item["name"],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                      "Size: ${item["size"]} | Color: ${item["color"]}"),
                                  Text("Qty: $quantity"),
                                  Text(
                                    "Rs. $itemTotal",
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.red),
                              onPressed: () => removeItem(index),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 10)
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total: Rs. ${getTotal()}",
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:   Colors.orange,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const CheckoutScreen(),
                            ),
                          );
                        },
                        child: const Text("Checkout"),
                      ),
                    ],
                  ),
                ),
              ],
            ),

      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        onTap: navigate,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.menu), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}