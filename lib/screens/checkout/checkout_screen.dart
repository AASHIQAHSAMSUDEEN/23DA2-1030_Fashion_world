import 'package:flutter/material.dart';
import '../cart/global_data.dart';
import '../home/home_screen.dart';
import '../home/profile_screen.dart';
import '../cart/cart_screen.dart';
import '../product/men_screen.dart';
import '../product/women_screen.dart';
import '../product/kids_screen.dart';
import '../product/accessories_screen.dart';
import '../product/newarrivals_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int selectedIndex = 1;

  String selectedPayment = "Cash on Delivery";
  final TextEditingController addressController = TextEditingController();

  int getTotal() {
    int total = 0;
    for (var item in globalCart) {
      int quantity = item["quantity"] ?? 1;
      int price = item["price"];
      total += price * quantity;
    }
    return total;
  }

  void placeOrder() async {
    if (globalCart.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Cart is empty")));
      return;
    }

    if (addressController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter delivery address")),
      );
      return;
    }

    final orderData = {
      "items": globalCart.map((item) {
        return {
          "name": item["name"],
          "price": item["price"],
          "image": item["image"],
          "size": item["size"],
          "quantity": item["quantity"] ?? 1,
        };
      }).toList(),

      "total": getTotal(),
      "address": addressController.text,
      "paymentMethod": selectedPayment,
      "status": "pending",
      "createdAt": FieldValue.serverTimestamp(),
    };

    try {
      await FirebaseFirestore.instance.collection("orders").add(orderData);

      globalCart.clear();

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text("🎉 Order Confirmed"),
          content: const Text("Your order has been placed successfully!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to place order: $e")));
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

              buildMenuItem(
                Icons.new_releases,
                "New Arrivals",
                const NewArrivalsScreen(),
              ),
              buildMenuItem(Icons.male, "Men", const MenCategoryPage()),
              buildMenuItem(Icons.female, "Women", const WomenCategoryPage()),
              buildMenuItem(Icons.child_care, "Kids", const KidsCategoryPage()),
              buildMenuItem(
                Icons.watch,
                "Accessories",
                const AccessoriesCategoryPage(),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildMenuItem(IconData icon, String title, Widget page) {
    return ListTile(
      leading: Icon(icon, color: Colors.brown),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }

  void navigate(int i) {
    setState(() => selectedIndex = i);

    if (i == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else if (i == 1) {
    } else if (i == 2) {
      showMenuOverlay();
    } else if (i == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CartScreen()),
      );
    } else if (i == 4) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ProfileScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EDED),

      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text("Checkout"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "🛍 Your Orders",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  ...globalCart.map((item) {
                    int quantity = item["quantity"] ?? 1;
                    int price = item["price"];
                    int total = price * quantity;

                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(item["image"]),
                      ),
                      title: Text(item["name"]),
                      subtitle: Text("Qty: $quantity | Size: ${item["size"]}"),
                      trailing: Text(
                        "Rs. $total",
                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),

            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "📍 Delivery Address",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Enter your full address to continue",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 10),

                  TextField(
                    controller: addressController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: "Enter delivery address...",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "💳 Payment Method",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Select a payment method to place order",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 10),

                  RadioListTile(
                    value: "Cash on Delivery",
                    groupValue: selectedPayment,
                    onChanged: (v) =>
                        setState(() => selectedPayment = v.toString()),
                    title: const Text("Cash on Delivery"),
                  ),

                  RadioListTile(
                    value: "Card Payment",
                    groupValue: selectedPayment,
                    onChanged: (v) =>
                        setState(() => selectedPayment = v.toString()),
                    title: const Text("Card Payment"),
                  ),
                ],
              ),
            ),

            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.brown, Color(0xFFBCAAA4)],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Rs. ${getTotal()}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: placeOrder,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.brown,
                      ),
                      child: const Text("Place Order 🚀"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        onTap: navigate,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}
