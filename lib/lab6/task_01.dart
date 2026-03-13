import 'package:flutter/material.dart';
import 'dart:math';

final random = Random();

class Task01 extends StatelessWidget {
  const Task01({super.key});

  @override
  Widget build(BuildContext context) {
    Color color = Colors.deepPurple;

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: const Center(
          child: Text(
            "Gesture Detector",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        backgroundColor: Colors.teal[700],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              'Tap the card to change the color',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            StatefulBuilder(
              builder: (context, setState) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      color = Color.fromARGB(
                        255,
                        random.nextInt(256),
                        random.nextInt(256),
                        random.nextInt(256),
                      );
                    });
                  },
                  child: Card(
                    color: color,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      height: 120,
                      width: 120,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
