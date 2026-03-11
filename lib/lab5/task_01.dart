import 'package:flutter/material.dart';

class Task01 extends StatelessWidget {
  const Task01({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 01',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 33, 32, 32),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 129, 11, 2),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Text('Top 1'),
                ),
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 129, 11, 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('Top 2'),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 400,
                  height: 300,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 129, 11, 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('Container 1'),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 129, 11, 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('Bottom 1'),
                ),
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 129, 11, 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('Bottom 2'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
