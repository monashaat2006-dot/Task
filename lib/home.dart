import 'package:flutter/material.dart';
import 'package:new_task/favourite.dart';
import 'package:new_task/product_screen.dart';
import 'package:new_task/profile.dart';


class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffFFF8F5),
        leading: Icon(Icons.location_on, color: Colors.orange),
        title: Text('Mansoura'),
      ),
      backgroundColor: Color(0xffFFF8F5),
      body: Column(
        children: [
          Row(
            children: [
              Text("""Order Your Foad
Fast And Free""", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
              Spacer(flex: 1),
              Image.network(
                scale: 4,
                'https://www.pngall.com/wp-content/uploads/12/Delivery-PNG-Background.png',
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search for food...",
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                categoryItem("Burgers", true),
                categoryItem("Pizza", false),
                categoryItem("Sandwiches", false),
                categoryItem("Drinks", false),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              itemCount: 4,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                return foodCard(context);
              },
            ),
          ),
          BottomNavigationBar(
            onTap: (index) {
              if (index == 0) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              } else if (index == 1) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => FavoritesScreen()),
                );
              } else if (index == 2) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
                );
              }
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite),
                label: "Favorites",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profile",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//Widget
Widget categoryItem(String text, bool active) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 8),
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    decoration: BoxDecoration(
      color: active ? Colors.orange : Colors.grey[200],
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(text, style: TextStyle(fontSize: 18)),
  );
}

Widget foodCard(BuildContext context) {
  return Container(
    margin: EdgeInsets.all(10),
    padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child: GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const BurgerDetailsPage()),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.network(
              "https://tse3.mm.bing.net/th/id/OIP.uPJNhmsCGP72JL72DmMLfwHaE8?rs=1&pid=ImgDetMain&o=7&rm=3",
              fit: BoxFit.cover,
            ),
          ),
          Text("Burger", style: TextStyle(fontWeight: FontWeight.bold)),
          Text("4.5 ⭐"),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("\$8.99"),
              CircleAvatar(
                backgroundColor: Colors.orange,
                child: Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
