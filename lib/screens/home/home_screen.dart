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


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
    
   final TextEditingController _searchController = TextEditingController();

final List<Map<String, dynamic>> allItems = [
  {"title": "New Arrivals", "page": const NewArrivalsScreen()},
  {"title": "Men", "page": const MenCategoryPage()},
  {"title": "Women", "page": const WomenCategoryPage()},
  {"title": "Kids", "page": const KidsCategoryPage()},
  {"title": "Accessories", "page": const AccessoriesCategoryPage()},
];



          
List<Map<String, dynamic>> filteredItems = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EDED),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 10),

        
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset("assets/images/logo.png", height: 60),
                      const SizedBox(width: 0),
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
                      
                      _iconBtn(Icons.person_outlined, () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginScreen()),
                        );
                      }),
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

          
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 5)
                  ],
                ),
                      child: TextField(
  controller: _searchController,
  onChanged: (value) {
    setState(() {
      filteredItems = allItems
          .where((item) =>
              item["title"].toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  },
  decoration: const InputDecoration(
    hintText: "Search Categories ...",
    prefixIcon: Icon(Icons.search),
    border: InputBorder.none,
    contentPadding: EdgeInsets.all(10)
  ),
),
                  
              ),
            ),
if (_searchController.text.isNotEmpty)
  Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 5),
      ],
    ),
    child: Column(
      children: filteredItems.map((item) {
        return ListTile(
          title: Text(item["title"]),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            _searchController.clear();
            setState(() {});
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => item["page"]),
            );
          },
        );
      }).toList(),
    ),
  ),
            const SizedBox(height: 20),

            
            bannerCard("assets/images/homeimage.png", "                  ✨WELCOME✨"),

            bannerWithButton(
              "assets/images/new.jpg",
              "New Arrivals",
              () => _navigate(context, const NewArrivalsScreen()),
            ),

          
            sectionCard("Men’s ", "assets/images/men.jpg",
                () => _navigate(context, const MenCategoryPage())),

            sectionCard("Women’s", "assets/images/womens.webp",
                () => _navigate(context, const WomenCategoryPage())),

            sectionCard("Kid’s", "assets/images/kids.webp",
                () => _navigate(context, const KidsCategoryPage())),

            sectionCard("Accessories", "assets/images/accessories.jpg",
                () => _navigate(context, const AccessoriesCategoryPage())),

            const SizedBox(height: 20),

          
            _contactBox(),

        
            _footer(context),

            const SizedBox(height: 20),
          ],
        ),
      ),

    
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: AppColors.button,
        unselectedItemColor: Colors.grey,
        onTap: (i) {
          setState(() => selectedIndex = i);
          if (i == 0) {
            _navigate(context, const HomeScreen());
          } else if (i==2){ showMenuOverlay(); }
          else if (i==1){_navigate(context, const CheckoutScreen());
           } else if (i==3){_navigate(context, const CartScreen());
           }else if (i==4){_navigate(context, const ProfileScreen());}

        },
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

  

  Widget _iconBtn(IconData icon, [VoidCallback? onTap]) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(50),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 26),
        ),
      ),
    );
  }

  void _navigate(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  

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
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.black.withOpacity(0.35),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
            if (showBtn)
              ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                ),
                child: const Text("Shop Now"),
              ),
          ],
        ),
      ),
    );
  }

  

  Widget _contactBox() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6)
        ],
      ),
      child: Column(
        children: [
          const Text("Need Help?",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 10),
          Text(
            "We’re here for you. Reach out anytime!",
            style: TextStyle(color: Colors.grey[700]),
          ),
          const SizedBox(height: 15),

          _contactRow(Icons.email, "support@fashionstore.com"),
          _contactRow(Icons.phone, "+94 77 123 4567"),
          _contactRow(Icons.location_on, "Colombo, Sri Lanka"),

          const SizedBox(height: 15),

          ElevatedButton.icon(
            onPressed: () {
               Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ContactScreen(),
      ),
    );
            },
            icon: const Icon(Icons.chat),
            label: const Text("Contact Us"),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 196, 176, 176),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  

  Widget _footer(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Divider(),

          const Text("Categories",
              style: TextStyle(fontWeight: FontWeight.bold)),

          _footerLink("New Arrivals", () => _navigate(context, const NewArrivalsScreen())),
          _footerLink("Men", () => _navigate(context, const MenCategoryPage())),
          _footerLink("Women", () => _navigate(context, const WomenCategoryPage())),
          _footerLink("Kids", () => _navigate(context, const KidsCategoryPage())),
          _footerLink("Accessories", () => _navigate(context, const AccessoriesCategoryPage())),

          const Divider(),

          const Text("Information",
              style: TextStyle(fontWeight: FontWeight.bold)),

          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: _infoCard("About Us", Icons.info_outline,
                    () => _navigate(context, const AboutScreen())),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _infoCard("Contact Us", Icons.support_agent,
                    () => _navigate(context, const ContactScreen())),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _footerLink(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Text(text,
            style: const TextStyle(
                color: Colors.blue,
                decoration: TextDecoration.underline)),
      ),
    );
  }

  Widget _infoCard(String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 196, 176, 176),
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 5)
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF4F3535)),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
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

            const Text(
              "Categories",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            buildMenuItem(Icons.new_releases, "New Arrivals", () {
              Navigator.pop(context);
              _navigate(context, const NewArrivalsScreen());
            }),

            buildMenuItem(Icons.male, "Men", () {
              Navigator.pop(context);
              _navigate(context, const MenCategoryPage());
            }),

            buildMenuItem(Icons.female, "Women", () {
              Navigator.pop(context);
              _navigate(context, const WomenCategoryPage());
            }),

            buildMenuItem(Icons.child_care, "Kids", () {
              Navigator.pop(context);
              _navigate(context, const KidsCategoryPage());
            }),

            buildMenuItem(Icons.watch, "Accessories", () {
              Navigator.pop(context);
              _navigate(context, const AccessoriesCategoryPage());
            }),

            

            const SizedBox(height: 10),
          ],
        ),
      
      );
    },
  );
}
Widget buildMenuItem(IconData icon, String title, VoidCallback onTap) {
  return ListTile(
    leading: Icon(icon, color: Colors.brown),
    title: Text(title),
    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    onTap: onTap,
  );
}
}