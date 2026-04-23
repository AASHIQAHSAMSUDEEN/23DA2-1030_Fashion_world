import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import '../auth/login_screen.dart';
import '../cart/cart_screen.dart';
import '../product/newarrivals_screen.dart';
import '../product/men_screen.dart';
import '../product/women_screen.dart';
import '../product/kids_screen.dart';
import '../product/accessories_screen.dart';
import '../checkout/checkout_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _currentIndex = 3;

  void _nav(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  void _navReplace(Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3ECEC),


      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        onTap: (i) {
          setState(() => _currentIndex = i);

          if (i == 0) {
            _navReplace(const HomeScreen());
          } else if(i==1){_navReplace(const CheckoutScreen());}
          else if (i == 2) {
            showMenuOverlay(); 
          } else if (i == 3) {
            _navReplace(const CartScreen());
          } else if (i == 4) {
            // already here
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

      
      body: Column(
        children: [

        
          Container(
            height: 220,
            width: double.infinity,
            decoration: const BoxDecoration(
              color:  Color.fromARGB(255, 46, 33, 33),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(60),
                bottomRight: Radius.circular(60),
              ),
            ),
            child: Stack(
              children: [

            
                Positioned(
                  top: 40,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                
                const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 55,
                        backgroundImage:
                            AssetImage("assets/images/profile.png"),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Aashiqah Samsudeen",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

      
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 246, 242, 242),
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10)
                ],
              ),
              child: ListView(
                children: [

            
                  const Text("Account Info",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 10),

                  _info(Icons.email, "aashiqah110@gmail.com"),
                  _info(Icons.phone, "0776788787"),
                  _info(Icons.location_on, "Colombo, Sri Lanka"),

                  const Divider(height: 30),

          
                  const Text("Account Settings",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 10),

                  _option(Icons.shopping_bag, "My Orders",
                      () => _nav(const CheckoutScreen())),

                  _option(Icons.shopping_cart, "My Cart",
                      () => _nav(const CartScreen())),

                  _option(Icons.settings, "Settings",
                      () {}),

                  _option(Icons.logout, "Logout",
                      () => _navReplace(const LoginScreen())),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  

  Widget _info(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.brown),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  Widget _option(IconData icon, String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.brown),
            const SizedBox(width: 12),
            Text(text,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w500)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios,
                size: 16, color: Colors.grey),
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

              buildMenuItem(Icons.new_releases, "New Arrivals",
                  () => _navReplace(const NewArrivalsScreen())),

              buildMenuItem(Icons.male, "Men",
                  () => _navReplace(const MenCategoryPage())),

              buildMenuItem(Icons.female, "Women",
                  () => _navReplace(const WomenCategoryPage())),

              buildMenuItem(Icons.child_care, "Kids",
                  () => _navReplace(const KidsCategoryPage())),

              buildMenuItem(Icons.watch, "Accessories",
                  () => _navReplace(const AccessoriesCategoryPage())),

              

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
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}