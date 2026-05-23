import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../auth/login_screen.dart';
import '../home/home_screen.dart';
import '../home/profile_screen.dart';
import '../cart/cart_screen.dart';
import '../checkout/checkout_screen.dart';
import '../product/men_screen.dart';
import '../product/women_screen.dart';
import '../product/kids_screen.dart';
import '../product/accessories_screen.dart';
import '../cart/global_data.dart';

class NewArrivalsScreen extends StatefulWidget {
  const NewArrivalsScreen({super.key});

  @override
  State<NewArrivalsScreen> createState() => _NewArrivalsScreenState();
}

class _NewArrivalsScreenState extends State<NewArrivalsScreen> {
  int _selectedIndex = 0;
  int selectedCategoryIndex = 0;

  final ScrollController _scrollController = ScrollController();
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  final Map<String, GlobalKey> categoryKeys = {
    "Trending": GlobalKey(),
    "Hot Deals": GlobalKey(),
    "Limited": GlobalKey(),
  };

  final List<Map<String, String>> categories = [
    {"name": "Trending", "image": "assets/images/summer.png"},
    {"name": "Hot Deals", "image": "assets/images/top1.png"},
    {"name": "Limited", "image": "assets/images/party1.png"},
  ];

  /// ✅ FIRESTORE STREAM
  Stream<QuerySnapshot> getNewArrivals() {
    return FirebaseFirestore.instance.collection("new_arrivals").snapshots();
  }

  String colorToName(Color color) {
    if (color == Colors.black) return "Black";
    if (color == Colors.red) return "Red";
    if (color == Colors.blue) return "Blue";
    return "Custom";
  }

  void scrollToCategory(String category, int index) {
    setState(() => selectedCategoryIndex = index);

    final ctx = categoryKeys[category]?.currentContext;

    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        alignment: 0,
      );
    }
  }

  void showProductOptions(Map<String, dynamic> product) {
    String selectedSize = "M";
    Color selectedColor = Colors.black;
    int quantity = 1;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product["name"],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),
                  const Text("Select Color"),

                  Row(
                    children: [
                      buildColor(
                        Colors.black,
                        selectedColor,
                        (c) => setState(() => selectedColor = c),
                      ),
                      buildColor(
                        Colors.red,
                        selectedColor,
                        (c) => setState(() => selectedColor = c),
                      ),
                      buildColor(
                        Colors.blue,
                        selectedColor,
                        (c) => setState(() => selectedColor = c),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  const Text("Select Size"),

                  Row(
                    children: ["S", "M", "L", "XL"].map((size) {
                      bool isSelected = selectedSize == size;
                      return GestureDetector(
                        onTap: () => setState(() => selectedSize = size),
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.brown : Colors.grey[200],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            size,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 10),
                  const Text("Quantity"),

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (quantity > 1) setState(() => quantity--);
                        },
                        icon: const Icon(Icons.remove),
                      ),
                      Text("$quantity"),
                      IconButton(
                        onPressed: () => setState(() => quantity++),
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown,
                      ),
                      onPressed: () {
                        globalCart.add({
                          "name": product["name"],
                          "price": product["price"],
                          "image": product["image"],
                          "size": selectedSize,
                          "color": colorToName(selectedColor),
                          "quantity": quantity,
                        });

                        Navigator.pop(context);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${product["name"]} added")),
                        );
                      },
                      child: const Text("Add to Cart"),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget buildColor(Color color, Color selected, Function(Color) onTap) {
    return GestureDetector(
      onTap: () => onTap(color),
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: selected == color ? Colors.brown : Colors.transparent,
            width: 2,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EDED),

      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              const SizedBox(height: 10),

              /// HEADER (UNCHANGED)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.person_outline),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const LoginScreen(),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.menu),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              /// SEARCH (UNCHANGED)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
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

              const SizedBox(height: 20),

              /// CATEGORY UI (UNCHANGED)
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    final isSelected = selectedCategoryIndex == index;

                    return GestureDetector(
                      onTap: () => scrollToCategory(cat["name"]!, index),
                      child: Container(
                        margin: const EdgeInsets.only(right: 16),
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: isSelected ? 38 : 34,
                              backgroundColor: Colors.white,
                              child: Image.asset(cat["image"]!, height: 42),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              cat["name"]!,
                              style: TextStyle(
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.w500,
                                color: Colors.brown,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              /// 🔥 FIRESTORE DATA (ONLY CHANGE)
              StreamBuilder<QuerySnapshot>(
                stream: getNewArrivals(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final allProducts = snapshot.data!.docs
                      .map((doc) => doc.data() as Map<String, dynamic>)
                      .toList();

                  return Column(
                    children: categories.map((cat) {
                      final filtered = allProducts.where((p) {
                        final matchCategory = p["type"] == cat["name"];
                        final matchSearch =
                            searchQuery.isEmpty ||
                            p["name"].toLowerCase().contains(searchQuery);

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
                              final product = filtered[index];

                              return GestureDetector(
                                onTap: () => showProductOptions(product),
                                child: Container(
                                  margin: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: Image.asset(product["image"]),
                                      ),
                                      Text(product["name"]),
                                      Text("Rs. ${product["price"]}"),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
