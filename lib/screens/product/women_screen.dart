import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../auth/login_screen.dart';
import '../home/home_screen.dart';
import '../home/profile_screen.dart';
import '../cart/cart_screen.dart';
import '../checkout/checkout_screen.dart';
import '../product/men_screen.dart';
import '../product/kids_screen.dart';
import '../product/accessories_screen.dart';
import '../product/newarrivals_screen.dart';
import '../cart/global_data.dart';

class WomenCategoryPage extends StatefulWidget {
  const WomenCategoryPage({super.key});

  @override
  State<WomenCategoryPage> createState() => _WomenCategoryPageState();
}

class _WomenCategoryPageState extends State<WomenCategoryPage> {
  int _selectedIndex = 0;
  int selectedCategoryIndex = 0;

  final ScrollController _scrollController = ScrollController();
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  final Map<String, GlobalKey> categoryKeys = {
    "Dresses": GlobalKey(),
    "Tops": GlobalKey(),
    "Jeans": GlobalKey(),
    "Saree": GlobalKey(),
  };

  final List<Map<String, String>> categories = [
    {"name": "Dresses", "image": "assets/images/dress1.png"},
    {"name": "Tops", "image": "assets/images/top1.png"},
    {"name": "Jeans", "image": "assets/images/jeans.png"},
    {"name": "Saree", "image": "assets/images/saree1.png"},
  ];

  Stream<QuerySnapshot> getWomenProducts() {
    return FirebaseFirestore.instance.collection("women_products").snapshots();
  }

  String colorToName(Color color) {
    if (color == Colors.pink) return "Pink";
    if (color == Colors.purple) return "Purple";
    if (color == Colors.red) return "Red";
    if (color == Colors.black) return "Black";
    return "Custom";
  }

  void scrollToCategory(String category, int index) {
    setState(() {
      selectedCategoryIndex = index;
    });

    final ctx = categoryKeys[category]?.currentContext;

    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void showProductOptions(Map<String, dynamic> product) {
    String selectedSize = "M";
    Color selectedColor = Colors.pink;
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
                        Colors.pink,
                        selectedColor,
                        (c) => setState(() => selectedColor = c),
                      ),
                      buildColor(
                        Colors.purple,
                        selectedColor,
                        (c) => setState(() => selectedColor = c),
                      ),
                      buildColor(
                        Colors.red,
                        selectedColor,
                        (c) => setState(() => selectedColor = c),
                      ),
                      buildColor(
                        Colors.black,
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
                            color: isSelected ? Colors.pink : Colors.grey[200],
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
                        backgroundColor: Colors.pink,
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
                          SnackBar(
                            content: Text("${product["name"]} added to cart"),
                          ),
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
            color: selected == color ? Colors.pink : Colors.transparent,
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

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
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
              MaterialPageRoute(builder: (_) => CheckoutScreen()),
            );
          } else if (index == 2) {
            showModalBottomSheet(
              context: context,
              builder: (_) => const Center(child: Text("Menu")),
            );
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

      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  const SizedBox(height: 10),

                  /// HEADER
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                        ),
                        IconButton(
                          icon: const Icon(Icons.person_outline),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// SEARCH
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

                  const SizedBox(height: 10),

                  /// CATEGORY CHIPS
                  SizedBox(
                    height: 60,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemBuilder: (context, index) {
                        final cat = categories[index];
                        final isSelected = selectedCategoryIndex == index;

                        return GestureDetector(
                          onTap: () => scrollToCategory(cat["name"]!, index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.pink : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: Text(
                                cat["name"]!,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  /// PRODUCTS
                  StreamBuilder<QuerySnapshot>(
                    stream: getWomenProducts(),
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
                            return p["type"] == cat["name"] &&
                                (searchQuery.isEmpty ||
                                    p["name"].toLowerCase().contains(
                                      searchQuery,
                                    ));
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
                                padding: const EdgeInsets.all(12),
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
                                            child: Image.asset(
                                              product["image"],
                                            ),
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

            /// FLOATING TOP LABEL
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.pink.withOpacity(0.95),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Center(
                  child: Text(
                    categories[selectedCategoryIndex]["name"]!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
