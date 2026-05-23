import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../auth/login_screen.dart';
import '../home/home_screen.dart';
import '../home/profile_screen.dart';
import '../cart/cart_screen.dart';
import '../checkout/checkout_screen.dart';
import '../product/men_screen.dart';
import '../product/women_screen.dart';
import '../product/accessories_screen.dart';
import '../product/newarrivals_screen.dart';
import '../cart/global_data.dart';

class KidsCategoryPage extends StatefulWidget {
  const KidsCategoryPage({super.key});

  @override
  State<KidsCategoryPage> createState() => _KidsCategoryPageState();
}

class _KidsCategoryPageState extends State<KidsCategoryPage> {
  int _selectedIndex = 0;
  int selectedCategoryIndex = 0;

  TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  final List<Map<String, String>> categories = [
    {"name": "Boys", "image": "assets/images/boy1.png"},
    {"name": "Girls", "image": "assets/images/girl1.png"},
    {"name": "Baby Wear", "image": "assets/images/baby1.png"},
  ];

  final Map<String, GlobalKey> categoryKeys = {
    "Boys": GlobalKey(),
    "Girls": GlobalKey(),
    "Baby Wear": GlobalKey(),
  };

  void showMenuOverlay() {
    showModalBottomSheet(
      context: context,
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
      leading: Icon(icon, color: Colors.green),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EDED),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() => _selectedIndex = index);

          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CheckoutScreen()),
            );
          } else if (index == 2) {
            showMenuOverlay();
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            );
          } else if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("products")
            .where("type", isEqualTo: "Kids")
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final products = snapshot.data!.docs;

          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value.toLowerCase();
                      });
                    },
                    decoration: InputDecoration(
                      hintText: "Search...",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                ...categories.map((cat) {
                  final filtered = products.where((doc) {
                    final data = doc.data() as Map<String, dynamic>;

                    final matchCategory = data["category"] == cat["name"];

                    final matchSearch =
                        searchQuery.isEmpty ||
                        data["name"].toString().toLowerCase().contains(
                          searchQuery,
                        );

                    return matchCategory && matchSearch;
                  }).toList();

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        key: categoryKeys[cat["name"]],
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          cat["name"]!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: filtered.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.85,
                            ),
                        itemBuilder: (context, index) {
                          final data =
                              filtered[index].data() as Map<String, dynamic>;

                          return Container(
                            margin: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Image.network(
                                    data["image"],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Text(data["name"]),
                                Text("Rs. ${data["price"]}"),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  );
                }).toList(),
              ],
            ),
          );
        },
      ),
    );
  }
}
