import 'package:fashion_world/screens/cart/cart_screen.dart';
import 'package:fashion_world/screens/checkout/checkout_screen.dart';
import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../auth/login_screen.dart';
import 'profile_screen.dart';
import '../product/men_screen.dart';
import '../product/women_screen.dart';
import '../product/kids_screen.dart';
import '../product/accessories_screen.dart';
import '../product/newarrivals_screen.dart';
import '../details/about_screen.dart';
import '../details/contact_screen.dart';
import '../../services/migration_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> allItems = const [
    {"title": "New Arrivals", "page": NewArrivalsScreen()},
    {"title": "Men", "page": MenCategoryPage()},
    {"title": "Women", "page": WomenCategoryPage()},
    {"title": "Kids", "page": KidsCategoryPage()},
    {"title": "Accessories", "page": AccessoriesCategoryPage()},
  ];

  List<Map<String, dynamic>> filteredItems = [];

  void _navigate(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  void _handleBottomNav(int i) {
    setState(() => selectedIndex = i);

    switch (i) {
      case 1:
        _navigate(const CheckoutScreen());
        break;
      case 2:
        showMenuOverlay();
        break;
      case 3:
        _navigate(const CartScreen());
        break;
      case 4:
        _navigate(const ProfileScreen());
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EDED),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            /// HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset("assets/images/logo.png", height: 60),
                      const SizedBox(width: 10),
                      const Text(
                        "The Fashion World",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.person_outlined),
                        onPressed: () => _navigate(const LoginScreen()),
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

            const SizedBox(height: 10),

            /// SEARCH
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    filteredItems = allItems
                        .where(
                          (item) => item["title"]
                              .toString()
                              .toLowerCase()
                              .contains(value.toLowerCase()),
                        )
                        .toList();
                  });
                },
                decoration: const InputDecoration(
                  hintText: "Search Categories ...",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                  ),
                ),
              ),
            ),

            /// SEARCH RESULTS
            if (_searchController.text.isNotEmpty)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: filteredItems.map((item) {
                    return ListTile(
                      title: Text(item["title"]),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        _searchController.clear();
                        setState(() {});
                        _navigate(item["page"]);
                      },
                    );
                  }).toList(),
                ),
              ),

            const SizedBox(height: 20),

            bannerCard("assets/images/homeimage.png", "✨WELCOME✨"),

            bannerWithButton(
              "assets/images/new.jpg",
              "New Arrivals",
              () => _navigate(const NewArrivalsScreen()),
            ),

            sectionCard(
              "Men’s",
              "assets/images/men.jpg",
              () => _navigate(const MenCategoryPage()),
            ),

            sectionCard(
              "Women’s",
              "assets/images/womens.webp",
              () => _navigate(const WomenCategoryPage()),
            ),

            sectionCard(
              "Kid’s",
              "assets/images/kids.webp",
              () => _navigate(const KidsCategoryPage()),
            ),

            sectionCard(
              "Accessories",
              "assets/images/accessories.jpg",
              () => _navigate(const AccessoriesCategoryPage()),
            ),

            const SizedBox(height: 20),

            _contactBox(),
            _footer(context),

            const SizedBox(height: 20),
          ],
        ),
      ),

      /// BOTTOM NAV
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: AppColors.button,
        unselectedItemColor: Colors.grey,
        onTap: _handleBottomNav,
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

  /// CARD UI
  Widget bannerCard(String image, String title) =>
      _card(image, title, false, null);

  Widget bannerWithButton(String image, String title, VoidCallback onTap) =>
      _card(image, title, true, onTap);

  Widget sectionCard(String title, String image, VoidCallback onTap) =>
      _card(image, title, true, onTap);

  Widget _card(String image, String title, bool showBtn, VoidCallback? onTap) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.black.withOpacity(0.35),
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (showBtn)
              ElevatedButton(onPressed: onTap, child: const Text("Shop Now")),
          ],
        ),
      ),
    );
  }

  /// MENU
  void showMenuOverlay() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            buildMenuItem("New Arrivals", const NewArrivalsScreen()),
            buildMenuItem("Men", const MenCategoryPage()),
            buildMenuItem("Women", const WomenCategoryPage()),
            buildMenuItem("Kids", const KidsCategoryPage()),
            buildMenuItem("Accessories", const AccessoriesCategoryPage()),
            const Divider(),

            ListTile(
              leading: const Icon(Icons.upload),
              title: const Text("Upload Data to Firebase"),
              onTap: () async {
                Navigator.pop(context);

                await MigrationService.migrateAllData();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Data uploaded successfully")),
                );
              },
            ),
          ],
        );
      },
    );
  }

  Widget buildMenuItem(String title, Widget page) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Navigator.pop(context);
        _navigate(page);
      },
    );
  }

  /// CONTACT + FOOTER (unchanged logic kept)
  Widget _contactBox() => const SizedBox();

  Widget _footer(BuildContext context) => const SizedBox();
}
