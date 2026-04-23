import 'package:fashion_world/screens/cart/cart_screen.dart';
import 'package:fashion_world/screens/checkout/checkout_screen.dart';
import 'package:fashion_world/screens/home/home_screen.dart';
import 'package:flutter/material.dart';
import '../details/contact_screen.dart';
import '../home/profile_screen.dart';
import '../auth/login_screen.dart';
import '../product/newarrivals_screen.dart';
import '../product/men_screen.dart';
import '../product/women_screen.dart';
import '../product/kids_screen.dart';
import '../product/accessories_screen.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  int selectedIndex = 0;

  void _navigate(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EDED),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

        
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back),
                    ),
                    Row(
                       children: [
    IconButton(
      icon: const Icon(Icons.home),
      onPressed: () {
        _navigate(context, const HomeScreen());
      },
    ),

   

    IconButton(
      icon: const Icon(Icons.person_outline),
      onPressed: () {
        _navigate(context, const LoginScreen());
      },
    ),
  ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 10),

          
              const Text(
                "About Us",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

            
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Online Fashion World is a modern clothing store that offers stylish and high-quality fashion for everyone. " "Our goal is to provide trendy outfits, comfortable wear, and affordable prices for men, women, and kids. " "We carefully select our collections to match the latest fashion trends so our customers can look confident " "and fashionable every day.\n\n" "Our platform is designed to make online shopping simple, enjoyable, and convenient. Customers can easily " "explore different categories, discover new arrivals, and find the perfect outfits for any occasion.",
                  textAlign: TextAlign.justify,
                ),
              ),

              const SizedBox(height: 20),

          
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 190, 175, 175),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Need some help?",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "For cash on delivery orders, please contact us via WhatsApp or call us.\n\n""Orders over LKR 10,000 will receive free shipping. \n\n" "Exchanges accepted.",
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 10),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 163, 135, 135),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          _navigate(context, const ContactScreen());
                        },
                        child: const Text("Contact Us"),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

            
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 18),
                        SizedBox(width: 8),
                        Text("123 Fashion Street, Batticaloa"),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.email, size: 18),
                        SizedBox(width: 8),
                        Text("fashionworld@email.com"),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.phone, size: 18),
                        SizedBox(width: 8),
                        Text("+94 77 734 5682"),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

          
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(),
                    const Text("Categories",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),

                    _footerLink("New Arrivals",
                        () => _navigate(context, const NewArrivalsScreen())),

                    _footerLink("Men",
                        () => _navigate(context, const MenCategoryPage())),

                    _footerLink("Women",
                        () => _navigate(context, const WomenCategoryPage())),

                    _footerLink("Kids",
                        () => _navigate(context, const KidsCategoryPage())),

                    _footerLink("Accessories",
                        () => _navigate(context, const AccessoriesCategoryPage())),
                  ],
                ),
              ),

              const SizedBox(height: 20),

            
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const SizedBox(width: 10),
                    Expanded(
                      child: _infoCard("About Us", Icons.info_outline, ()=> _navigate(context, const AboutScreen()),),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _infoCard(
                        "Contact Us",
                        Icons.support_agent,
                        () => _navigate(context, const ContactScreen()),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

          
              const Text(
                "Fashion Made for Everyone",
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        onTap: (i) {
          setState(() => selectedIndex = i);

          if (i == 0) {
            _navigate(context, const HomeScreen());
          } else if (i == 1) {
            _navigate(context, const CheckoutScreen());
          } else if (i == 2) {
           showMenuOverlay();
          } else if (i == 3) {
            _navigate(context, const CartScreen());
        }else if (i == 4) {
            _navigate(context, const ProfileScreen());}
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

  
  Widget _infoCard(String title, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 196, 176, 176),
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 5)
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.orange),
            const SizedBox(height: 5),
            Text(title),
          ],
        ),
      ),
    );
  }


  Widget _footerLink(String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title),
            const Icon(Icons.arrow_forward_ios, size: 14),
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