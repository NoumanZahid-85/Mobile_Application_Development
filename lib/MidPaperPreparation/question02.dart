import 'package:flutter/material.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final TextEditingController _qtyController = TextEditingController();

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  void _addToCart(BuildContext context) {
    String qty = _qtyController.text.trim();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Added to Cart"),
        content: Text("Quantity: $qty\nItem added successfully!"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Detail")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network("https://picsum.photos/300/200", height: 200),
            SizedBox(height: 20),
            Text(
              "Product Name",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _qtyController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Quantity",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _addToCart(context),
              child: Text("Add to Cart"),
            ),
          ],
        ),
      ),
    );
  }
}
