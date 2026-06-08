import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EventRegisterApp extends StatelessWidget {
  const EventRegisterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const EventListScreen();
  }
}
// This is the EventData with four parameters.
class EventData {
  final String title;
  final String shortDescription;
  final String fullDescription;
  final String date;
  final String venue;

  const EventData({
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.date,
    required this.venue,
  });
}

class EventListScreen extends StatelessWidget {
  const EventListScreen({super.key});

  static final List<EventData> events = [
    const EventData(
      title: 'Coding Workshop',
      shortDescription: 'Hands-on Flutter and app development session.',
      fullDescription:
          'A beginner-friendly coding workshop focused on Flutter basics, widgets, and app navigation.',
      date: '10 April 2026',
      venue: 'Computer Lab A',
    ),
    const EventData(
      title: 'Sports Day',
      shortDescription: 'Track, field, and team competitions on campus.',
      fullDescription:
          'A full-day sports event with football, relay races, and indoor games for all students.',
      date: '14 April 2026',
      venue: 'University Ground',
    ),
    const EventData(
      title: 'Art Competition',
      shortDescription: 'Show your creativity in painting and sketching.',
      fullDescription:
          'An inter-department art competition where students can present painting, sketch, and digital art.',
      date: '18 April 2026',
      venue: 'Fine Arts Hall',
    ),
    const EventData(
      title: 'Career Talk',
      shortDescription: 'Industry experts share career guidance and tips.',
      fullDescription:
          'A session with invited professionals discussing internships, placements, resume building, and interviews.',
      date: '22 April 2026',
      venue: 'Auditorium',
    ),
    const EventData(
      title: 'Science Expo',
      shortDescription: 'Student projects and innovation showcase.',
      fullDescription:
          'Explore science and engineering projects prepared by students across different departments.',
      date: '25 April 2026',
      venue: 'Innovation Center',
    ),
    const EventData(
      title: 'Technical Symposium',
      shortDescription: 'Panel discussions and tech talks on latest trends.',
      fullDescription:
          'A technical symposium with panel discussions on AI, blockchain, and emerging technologies.',
      date: '29 April 2026',
      venue: 'Conference Hall',
    ),
    const EventData(
      title: 'Entrepreneurship Workshop',
      shortDescription: 'Learn from successful entrepreneurs and startups.',
      fullDescription:
          'A workshop with entrepreneurs sharing their journey from idea to launch and growth.',
      date: '3 May 2026',
      venue: 'Business Incubator',
    ),
    const EventData(
      title: 'Music Festival',
      shortDescription: 'Live performances and music workshops.',
      fullDescription:
          'A music festival with live performances from local bands and workshops on music production.',
      date: '7 May 2026',
      venue: 'Campus Quad',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'University Events',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.event_available, size: 25),
              title: Text(
                event.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(event.shortDescription),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EventDetailScreen(event: event),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class EventDetailScreen extends StatelessWidget {
  final EventData event;

  const EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //automaticallyImplyLeading: false,
        title: const Text(
          'Event Details',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              event.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(event.fullDescription, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            Text('Date: ${event.date}', style: const TextStyle(fontSize: 15)),
            const SizedBox(height: 6),
            Text('Venue: ${event.venue}', style: const TextStyle(fontSize: 15)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          RegistrationScreen(eventTitle: event.title),
                    ),
                  );
                },
                child: const Text(
                  'Register Now',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RegistrationScreen extends StatefulWidget {
  final String eventTitle;

  const RegistrationScreen({super.key, required this.eventTitle});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _studentIdController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _studentIdController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return emailRegex.hasMatch(email);
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Registration successful for ${widget.eventTitle}! ${_nameController.text} ${_studentIdController.text}',
          ),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
      _nameController.clear();
      _emailController.clear();
      _studentIdController.clear();
      _phoneController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill in all fields!'),
          backgroundColor: Colors.red[400],
        ),
      );
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Registration Form',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text(
                'Event: ${widget.eventTitle}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!_isValidEmail(value.trim())) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _studentIdController,
                decoration: const InputDecoration(
                  labelText: 'Student ID',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your student ID';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                controller: _phoneController,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your phone number';
                  }
                  if (value.trim().length < 11) {
                    return 'Please enter a valid 11-digit phone number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _submitForm,
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
