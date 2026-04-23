import 'package:flutter/material.dart';
import '../auth/login_screen.dart';
import '../home/home_screen.dart';
import '../home/profile_screen.dart';
import '../cart/cart_screen.dart';
import '../checkout/checkout_screen.dart';
import '../product/women_screen.dart';
import '../product/kids_screen.dart';
import '../product/accessories_screen.dart';
import '../product/newarrivals_screen.dart';
import '../cart/global_data.dart';

class MenCategoryPage extends StatefulWidget {
  const MenCategoryPage({super.key});

  @override
  State<MenCategoryPage> createState() => _MenCategoryPageState();
}

class _MenCategoryPageState extends State<MenCategoryPage> {
  int _selectedIndex = 0;
  int selectedCategoryIndex = 0;

  final ScrollController _scrollController = ScrollController();
  

  TextEditingController searchController = TextEditingController();
String searchQuery = "";

  final Map<String, GlobalKey> categoryKeys = {
    "Shirt": GlobalKey(),
    "Trouser": GlobalKey(),
    "T-shirt": GlobalKey(),
    "Shorts": GlobalKey(),
  };

  final List<Map<String, String>> categories = [
    {"name": "Shirt", "image": "assets/images/s1.png"},
    {"name": "Trouser", "image": "assets/images/t1.png"},
    {"name": "T-shirt", "image": "assets/images/ts1.png"},
    {"name": "Shorts", "image": "assets/images/shorts.png"},
  ];

  final List<Map<String, dynamic>> products = [
    {"name": "Check Shirt", "price": 2500, "image": "assets/images/s1.png", "type": "Shirt"},
    {"name": "Mini Check Shirt", "price": 3000, "image": "assets/images/s2.png", "type": "Shirt"},
    {"name": "Plain Shirt", "price": 1700, "image": "assets/images/s3.png", "type": "Shirt"},
    {"name": "Formal Shirt", "price": 2800, "image": "assets/images/s4.png", "type": "Shirt"},
    {"name": "Trouser", "price": 2000, "image": "assets/images/t1.png", "type": "Trouser"},
    {"name": "Classic Trouser", "price": 2000, "image": "assets/images/t2.png", "type": "Trouser"},
    {"name": "Basic T-shirt", "price": 1200, "image": "assets/images/ts1.png", "type": "T-shirt"},
    {"name": "Plain T-shirt", "price": 1500, "image": "assets/images/ts2.png", "type": "T-shirt"},
    {"name": "Casual Shorts", "price": 1000, "image": "assets/images/shorts.png", "type": "Shorts"},
  ];

  String colorToName(Color color) {
    if (color == Colors.blue) return "Blue";
    if (color == Colors.red) return "Red";
    if (color == Colors.black) return "Black";
    return "Custom";
  }

  void scrollToCategory(String category, int index) {
    setState(() => selectedCategoryIndex = index);

    final context = categoryKeys[category]?.currentContext;

    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        alignment: 0, // IMPORTANT FIX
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
                  Text(product["name"],
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 10),
                  const Text("Select Color"),

                  Row(
                    children: [
                      buildColor(Colors.black, selectedColor, (c) => setState(() => selectedColor = c)),
                      buildColor(Colors.red, selectedColor, (c) => setState(() => selectedColor = c)),
                      buildColor(Colors.blue, selectedColor, (c) => setState(() => selectedColor = c)),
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
                          child: Text(size,
                              style: TextStyle(
                                  color: isSelected ? Colors.white : Colors.black)),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 10),
                  const Text("Quantity"),

                  Row(
                    children: [
                      IconButton(
                        onPressed: () => setState(() {
                          if (quantity > 1) quantity--;
                        }),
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
                        backgroundColor: const Color.fromARGB(255, 201, 178, 178),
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
              const Text("Categories",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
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

  Widget buildMenuItem(IconData icon, String title, Widget page) {
    return ListTile(
      leading: Icon(icon, color: Colors.brown),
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
            Navigator.push(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
          } else if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckoutScreen()));
          } else if (index == 2) {
            showMenuOverlay();
          } else if (index == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
          } else if (index == 4) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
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
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [

              const SizedBox(height: 10),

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
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.person_outline),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.menu),
          onPressed: showMenuOverlay,
        ),
      ],
    ),
  ],
),
              ),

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
const SizedBox(height: 15),

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(15),
    child: Stack(
      children: [
        Image.asset(
          "assets/images/men.jpg", 
          height: 160,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Container(
          height: 160,
          color: Colors.black.withOpacity(0.35),
        ),
        const Positioned(
          left: 16,
          bottom: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Men Collection",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "New style, new you",
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
),
              const SizedBox(height: 10),
             const Padding(
  padding: EdgeInsets.only(left: 16, top: 20, bottom: 8),
  child: Align(
    alignment: Alignment.centerLeft,
    child: Text(
      "Categories",
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    ),
  ),
),
        SizedBox(
  height: 120,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    itemCount: categories.length,
    itemBuilder: (context, index) {
      final cat = categories[index];
      final isSelected = selectedCategoryIndex == index;

      return GestureDetector(
        onTap: () => scrollToCategory(cat["name"]!, index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.only(right: 16),
          child: Column(
            children: [

              
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: isSelected
                      ? const LinearGradient(
                          colors: [Colors.brown, Colors.orange],
                        )
                      : null,
                  border: Border.all(
                    color: isSelected ? Colors.transparent : Colors.grey.shade300,
                    width: 1.5,
                  ),
                ),
                child: CircleAvatar(
                  radius: isSelected ? 38 : 34,
                  backgroundColor: Colors.white,
                  child: Image.asset(
                    cat["image"]!,
                    height: 42,
                  ),
                ),
              ),

              const SizedBox(height: 6),

            
              Text(
                cat["name"]!,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? Colors.brown : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      );
    },
  ),
),

              
              ...categories.map((cat) {
                final filtered = products.where((p) {
  final matchCategory = p["type"] == cat["name"];
  final matchSearch = searchQuery.isEmpty ||
      p["name"].toLowerCase().contains(searchQuery);

  return matchCategory && matchSearch;
}).toList();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      key: categoryKeys[cat["name"]],
                      padding: const EdgeInsets.all(16),
                      child: Text(cat["name"]!,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filtered.length,
                      padding: const EdgeInsets.all(12),
                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount:
                            MediaQuery.of(context).size.width > 900 ? 4 : 2,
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
                                    fit: BoxFit.cover,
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
            ],
          ),
        ),
      ),
    );
  }
}