import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  get appBar => null;

  @override
  Widget build(BuildContext context) {
    // Defining the custom purple color from the image
    final Color buttonColor = Colors.redAccent;
    final Color containerColor = Colors.grey.shade100; // Light grey for cards to stand out on white

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        iconTheme: const IconThemeData(
            color: Colors.white
        ),
        title: Text('About',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        // automaticallyImplyLeading: false, // Set to true if you want a back arrow
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildActionCard(
              title: "Write a review",
              description: "If you have any comments or suggestions on how to improve the application, we will be glad to hear from you.",
              buttonText: "Rate us",
              icon: Icons.star_border,
              containerColor: containerColor,
              buttonColor: buttonColor,
              onTap: () {
                // Handle rating logic
              },
            ),

            const SizedBox(height: 16),

            // --- Section 2: How to Use & App Info ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: containerColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    "About",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    'Welcome to Pin2Help!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Our mission is to connect people who want to help street animals with volunteers who can provide that help. Here\'s how it works:',
                  ),
                  SizedBox(height: 24),
                  Text(
                    '1. See an Animal in Need',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'When you see a street animal that needs food, water, or medical attention, you can report it.',
                  ),
                  SizedBox(height: 16),
                  Text(
                    '2. Report at the Location',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Use the "Report at My Location" button on the map screen for the fastest reporting. Your GPS location will be automatically used to create a pin.',
                  ),
                  SizedBox(height: 16),
                  Text(
                    '3. A Red Pin is Created',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'A red pin appears on the map for everyone to see. This signals that an animal needs help.',
                  ),
                  SizedBox(height: 16),
                  Text(
                    '4. Volunteers Take Action',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Registered volunteers can see the pin, get directions, and go to the location to provide help.',
                  ),
                  SizedBox(height: 16),
                  Text(
                    '5. The Pin Turns Green',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Once help has been provided, the helper marks the case as complete, and the pin turns green. This lets everyone know the animal has been attended to.',
                  ),
                  SizedBox(height: 16),
                  Text(
                    '6. The Pin Disappears',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'After 2 minutes, the green pin is automatically removed from the map to keep it clean and up-to-date.',
                  ),
                  SizedBox(height: 24),
                  Text(
                    'Thank you for being a part of our community and for helping animals in need!',
                    style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),
            const Text(
              "This application was made by Pin2Help Team.", // Updated context
              style: TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                "1.0.0",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );

  }

  // --- Helper Widget to build the Cards ---
  Widget _buildActionCard({
    required String title,
    required String description,
    required String buttonText,
    required IconData icon,
    required Color containerColor,
    required Color buttonColor,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title, style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description, style: const TextStyle(
              fontSize: 14,
              color: Colors.black54, // Softer grey text
              height: 1.4, // Better line spacing for reading
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: onTap,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.redAccent,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Text(buttonText, style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}