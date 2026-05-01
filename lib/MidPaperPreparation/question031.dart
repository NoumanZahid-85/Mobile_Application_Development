import 'package:flutter/material.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  // Using ArrayList (List in Dart) to store menu items
  List<Map<String, dynamic>> menuItems = [
    {"name": "Espresso", "price": 250},
    {"name": "Latte", "price": 350},
    {"name": "Cappuccino", "price": 300},
    {"name": "Americano", "price": 280},
    {"name": "Mocha", "price": 400},
    {"name": "Tea", "price": 100},
    {"name": "Coffee", "price": 150},
    {"name": "Tea", "price": 100},
    {"name": "Coffee", "price": 150},
    {"name": "Tea", "price": 100},
    {"name": "Coffee", "price": 150},
    {"name": "Tea", "price": 100},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Coffee Menu",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.brown,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(Icons.coffee, color: Colors.brown),
              title: Text(
                menuItems[index]["name"] as String,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Text("Rs. ${menuItems[index]["price"]}"),
              trailing: ElevatedButton(
                onPressed: () {
                  // Add to cart logic (for Part 3 if needed)
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Added to cart!",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      backgroundColor: Colors.brown,
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
                child: Text("Order", style: TextStyle(color: Colors.white)),
              ),
            ),
          );
        },
      ),
    );
  }
}
