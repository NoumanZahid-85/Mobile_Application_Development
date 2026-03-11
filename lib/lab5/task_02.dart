import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Task02 extends StatelessWidget {
  const Task02({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 02',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[850], // grey background
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // b. circular avatar of radius 50
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    'https://media.licdn.com/dms/image/v2/D4D03AQHX0K63IZvdkg/profile-displayphoto-crop_800_800/B4DZxTVmtAJcAI-/0/1770924699281?e=1774483200&v=beta&t=SYFDCEtXJH7g_hgmjtZ4AFS5EQuenBhOMlpuvsAZ7cs',
                  ),
                ),
                const SizedBox(height: 20),
                // c. Name with ZenKurenaido, bold, white, size 30
                Text(
                  'Nouman Zahid',
                  style: GoogleFonts.zenKurenaido(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                // d. email with Lato, bold, white, size 20, letter spacing 3
                Text(
                  'noumanzahid@example.com',
                  style: GoogleFonts.lato(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 30),
                // e. phone: green content, white background, padding & margin
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 8,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  color: Colors.white,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const Icon(Icons.phone, color: Colors.green),
                      const SizedBox(width: 16),
                      Text(
                        '+92 300 7676767',
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
                // f. email: green content, white background, padding & margin
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 8,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  color: Colors.white,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const Icon(Icons.email, color: Colors.green),
                      const SizedBox(width: 16),
                      Text(
                        'noumanzahid@example.com',
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
