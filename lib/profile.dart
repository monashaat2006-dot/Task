import 'package:flutter/material.dart';
import 'home.dart';
import 'favourite.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: Column(
        children: [
          SizedBox(height: 60),
          const SizedBox(height: 20),

          CircleAvatar(
            backgroundImage: AssetImage(
              'image/WhatsApp Image 2026-03-18 at 6.09.17 AM.jpeg',
            ),
            radius: 50,
          ),

          const SizedBox(height: 10),

          const Text(
            "Mohamed Nashaat",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const Text(
            "mo.nashaat2006@gmail.com",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),

          /// 📋 القائمة
          Expanded(
            child: ListView(
              children: [
                buildItem(Icons.person, "Edit Profile"),
                buildItem(Icons.location_on, "My Addresses"),
                buildItem(Icons.shopping_bag, "Order History"),
                buildItem(Icons.favorite, "Favorites"),
                buildItem(Icons.payment, "Payment Methods"),
                buildItem(Icons.notifications, "Notifications"),
                buildItem(Icons.help, "Help & Support"),
                buildItem(Icons.settings, "Settings"),
              ],
            ),
          ),
        ],
      ),

      /// 🔻 Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => HomeScreen()),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => FavoritesScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  /// 🔹 عنصر في القائمة
  Widget buildItem(IconData icon, String text) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(text),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
