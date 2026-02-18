import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VendorScreen extends StatelessWidget {
  const VendorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        title: Text('Help an Animal',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [


            const SizedBox(height: 16),

            // Animal Type
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: "Animal Type",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "Dog", child: Text("Dog")),
                DropdownMenuItem(value: "Cat", child: Text("Cat")),
                DropdownMenuItem(value: "Cow", child: Text("Cow")),
                DropdownMenuItem(value: "Bird", child: Text("Bird")),
              ],
              onChanged: (value) {},
            ),

            const SizedBox(height: 12),

            // Problem Type
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: "Problem",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "Injured", child: Text("Injured")),
                DropdownMenuItem(value: "Sick", child: Text("Sick")),
                DropdownMenuItem(value: "Hungry", child: Text("Hungry")),
                DropdownMenuItem(value: "Abandoned", child: Text("Abandoned")),
              ],
              onChanged: (value) {},
            ),

            const SizedBox(height: 12),

            // Description
            TextField(
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Describe the problem",
                border: OutlineInputBorder(),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
