import 'package:flutter/material.dart';
import 'package:new_task/profile.dart';
import 'home.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          "4 Favorite Items",
          style: TextStyle(color: Colors.black),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(10),
        children: const [
          FavoriteItem(
            name: "Classic Beef Burger",
            price: "\$8.99",
            rating: "4.5",
            image:
                "https://tse3.mm.bing.net/th/id/OIP.uPJNhmsCGP72JL72DmMLfwHaE8?rs=1&pid=ImgDetMain&o=7&rm=3",
          ),
          FavoriteItem(
            name: "Double Cheese",
            price: "\$11.50",
            rating: "4.7",
            image:
                "https://tse3.mm.bing.net/th/id/OIP.uPJNhmsCGP72JL72DmMLfwHaE8?rs=1&pid=ImgDetMain&o=7&rm=3",
          ),
          FavoriteItem(
            name: "Spicy Burger",
            price: "\$9.50",
            rating: "4.4",
            image:
                "https://tse3.mm.bing.net/th/id/OIP.uPJNhmsCGP72JL72DmMLfwHaE8?rs=1&pid=ImgDetMain&o=7&rm=3",
          ),
          FavoriteItem(
            name: "Mushroom Burger",
            price: "\$10.20",
            rating: "4.8",
            image:
                "https://tse3.mm.bing.net/th/id/OIP.uPJNhmsCGP72JL72DmMLfwHaE8?rs=1&pid=ImgDetMain&o=7&rm=3",
          ),
        ],
      ),

      /// 🔻 Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => HomeScreen()),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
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
}

/// 🔸 كارت العنصر
class FavoriteItem extends StatelessWidget {
  final String name;
  final String price;
  final String rating;
  final String image;

  const FavoriteItem({
    super.key,
    required this.name,
    required this.price,
    required this.rating,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          /// 🍔 صورة
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 10),

          /// 📄 تفاصيل
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),

                const SizedBox(height: 5),

                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 16),
                    Text(rating),
                  ],
                ),

                const SizedBox(height: 5),

                Text(
                  price,
                  style: const TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          /// ❤️ أيقونة الفيفوريت
          const Icon(Icons.favorite, color: Colors.red),
        ],
      ),
    );
  }
}
