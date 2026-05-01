import 'package:flutter/material.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  // ArrayList to store orders (username, drink name, date)
  List<Map<String, dynamic>> ordersList = [
    {
      "username": "Nouman Zahid",
      "drinkName": "Latte",
      "date": "2024-03-15",
      "status": "Pending",
    },
    {
      "username": "Hassan Zahid",
      "drinkName": "Espresso",
      "date": "2024-03-15",
      "status": "Placed",
    },
    {
      "username": "Ali Zahid",
      "drinkName": "Mocha",
      "date": "2024-03-14",
      "status": "Pending",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Customer Orders",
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
        itemCount: ordersList.length,
        itemBuilder: (context, index) {
          final order = ordersList[index];
          final userName = order["username"];
          final drinkName = order["drinkName"];
          final date = order["date"];
          final status = order["status"] as String;
          return Card(
            margin: EdgeInsets.all(10),
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Username/ID
                  Row(
                    children: [
                      Icon(Icons.person, color: Colors.brown, size: 25),
                      SizedBox(width: 8),
                      Text(
                        "User: $userName",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  // Drink Name
                  Row(
                    children: [
                      Icon(Icons.coffee, color: Colors.brown, size: 20),
                      SizedBox(width: 8),
                      Text("Drink: $drinkName"),
                    ],
                  ),
                  SizedBox(height: 8),

                  // Date
                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 20, color: Colors.brown),
                      SizedBox(width: 8),
                      Text("Date: $date"),
                    ],
                  ),
                  SizedBox(height: 8),

                  // Status Badge (Pending/Placed)
                  Chip(
                    label: Text(status),
                    backgroundColor: status == "Pending"
                        ? Colors.orange[100]
                        : Colors.green[100],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
