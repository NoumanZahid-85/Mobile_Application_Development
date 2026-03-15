import 'package:flutter/material.dart';

class UniApp extends StatefulWidget {
  const UniApp({super.key});

  @override
  State<UniApp> createState() => _UniAppState();
}

class _UniAppState extends State<UniApp> {
  final nameController = TextEditingController();
  final idController = TextEditingController();
  String? selectedEvent;
  double interestRate = 0.0;
  final msgController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: const Text(
            'Campus Event Registration',
            style: TextStyle(color: Colors.white),
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: 20),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  labelStyle: TextStyle(color: Colors.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: idController,
                decoration: InputDecoration(
                  labelText: 'Student ID',
                  labelStyle: TextStyle(color: Colors.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 20),
              DropdownButton(
                value: selectedEvent,
                hint: Text('Select Event'),
                items: ['Coding Workshop', 'Sports Day', 'Art Competition']
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(e, style: TextStyle(color: Colors.black)),
                      ),
                    )
                    .toList(),
                onChanged: (newValue) {
                  setState(() {
                    selectedEvent = newValue;
                  });
                },
              ),
              SizedBox(height: 20),
              Slider(
                value: interestRate,
                min: 0,
                max: 10,
                divisions: 10,
                label: 'Interest Rate: $interestRate%',
                activeColor: Colors.blue,
                inactiveColor: Colors.grey,
                onChanged: (value) {
                  setState(() {
                    interestRate = value;
                  });
                },
              ),
              SizedBox(height: 20),
              TextField(
                controller: msgController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'I want to join the event because...',
                  labelStyle: TextStyle(color: Colors.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  if (nameController.text.isEmpty ||
                      idController.text.isEmpty ||
                      selectedEvent == null ||
                      interestRate == 0.0 ||
                      msgController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: Text(
                              'Please fill in all fields!',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        backgroundColor: Colors.red[400],
                      ),
                    );
                    return;
                  } else {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: Colors.blue[400],
                        title: Text(
                          'Registration Successful',
                          style: TextStyle(color: Colors.white),
                        ),
                        content: Text(
                          'You have successfully registered for the event!',
                          style: TextStyle(color: Colors.white),
                        ),
                        actions: [
                          TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.white,
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              'Close',
                              style: TextStyle(
                                color: Colors.blue[400],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                },
                child: Text(
                  'Register',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
