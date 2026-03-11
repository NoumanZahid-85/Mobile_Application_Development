import 'package:flutter/material.dart';

class SectionB extends StatelessWidget {
  const SectionB({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Basic Screen Layout",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        // Here I make one main column(multi-child) and inside it I make three rows.
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // heading container
            Container(
              padding: const EdgeInsets.all(10),  
              height: MediaQuery.of(context).size.height * 0.1,
              width: MediaQuery.of(context).size.width,
              color: const Color.fromARGB(255, 103, 58, 183),
              child: const Center(
                child: Text(
                  "Basic Screen Layout",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Here I make one row(multi-child) and inside it I make three containers.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Here I make one container(single-child) and inside it I put a text.
                Container(
                  height: 140,
                  width: 140,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.all(10),
                  color: const Color.fromARGB(255, 103, 58, 183),
                  child: Center(
                    child: const Text(
                      "Purple Box",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Here I make one container(single-child).
                Container(
                  height: 140,
                  width: 140,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.all(10),
                  color: const Color.fromARGB(255, 88, 200, 91),
                ),
                // Here I make one container(single-child).
                Container(
                  height: 140,
                  width: 140,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.all(10),
                  color: const Color.fromARGB(255, 103, 58, 183),
                ),
              ],
            ),
            //  give some space and line between the two rows.
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 140,
                  width: 140,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.all(10),
                  color: const Color.fromARGB(255, 88, 200, 91),
                ),
                Container(
                  height: 140,
                  width: 140,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.all(10),
                  color: const Color.fromARGB(255, 103, 58, 183),
                  child: Center(
                    child: const Text(
                      "Purple Box",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Container(
                  height: 140,
                  width: 140,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.all(10),
                  color: const Color.fromARGB(255, 88, 200, 91),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 140,
                  width: 140,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.all(10),
                  color: const Color.fromARGB(255, 103, 58, 183),
                ),
                Container(
                  height: 140,
                  width: 140,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.all(10),
                  color: const Color.fromARGB(255, 88, 200, 91)
                ),
                Container(
                  height: 140,
                  width: 140,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.all(10),
                  color: const Color.fromARGB(255, 103, 58, 183),
                  child: Center(
                    child: const Text(
                      "Purple Box",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
