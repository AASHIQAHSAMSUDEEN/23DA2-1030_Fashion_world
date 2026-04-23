import 'package:fashion_world/screens/cart/cart_screen.dart';
import 'package:fashion_world/screens/checkout/checkout_screen.dart';
import 'package:fashion_world/screens/home/home_screen.dart';
import 'package:flutter/material.dart';
import '../home/profile_screen.dart';
import '../auth/login_screen.dart';
import '../product/men_screen.dart';
import '../product/women_screen.dart';
import '../product/kids_screen.dart';
import '../product/accessories_screen.dart';
import '../product/newarrivals_screen.dart';


class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {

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
                          onPressed: () =>
                              _navigate(context, const HomeScreen()),
                        ),
                       
                        IconButton(
                          icon: const Icon(Icons.person_outline),
                          onPressed: () =>
                              _navigate(context, const LoginScreen()),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 10),

  
              const Text(
                "Get in Touch",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "We would love to hear from you! Whether you have a question about our products, "
                  "orders, or anything else, our team is ready to help.",
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),

      
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [

                    _inputField("Your Name"),
                    const SizedBox(height: 10),

                    _inputField("Email Address"),
                    const SizedBox(height: 10),

                    _inputField("Your Message", maxLines: 4),
                    const SizedBox(height: 15),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text("Send Message"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

      
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.location_on),
                          SizedBox(width: 10),
                          Text("123 Fashion Street, Batticaloa"),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.email),
                          SizedBox(width: 10),
                          Text("fashionworld@email.com"),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.phone),
                          SizedBox(width: 10),
                          Text("+94 77 734 5682"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

            
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.chat),
                    label: const Text("WhatsApp"),
                  ),

                  const SizedBox(width: 10),

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.call),
                    label: const Text("Call"),
                  ),
                ],
              ),

              const SizedBox(height: 20),

            
              const Text(
                "We're here to help you anytime ❤️",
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
          } else if (i == 2) {showMenuOverlay();
          }else if (i == 3) {
            _navigate(context, const CartScreen());
        }else if (i == 4) {
            _navigate(context, const ProfileScreen());
        }},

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

  Widget _inputField(String hint, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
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