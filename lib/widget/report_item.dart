import 'package:flutter/material.dart';

const _primaryColor = Color(0xffec4b4b);

class ReportItem extends StatelessWidget {
  final String title;
  final String description;
  final String animalType;
  final String? coordinates;
  final DateTime timestamp;

  const ReportItem({
    Key? key,
    required this.title,
    required this.description,
    required this.animalType,
    this.coordinates,
    required this.timestamp,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      elevation: 0, // Flat design to match new clean look
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200), // Subtle border
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: CircleAvatar(
          backgroundColor: Colors.grey.shade200, // Matches your ReportSection style
          radius: 24,
          child: Icon(
            _getIconForAnimalType(animalType),
            color: Colors.black, // Dark icon for contrast
            size: 20,
          ),
        ),
        title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(description, style: TextStyle(color: Colors.grey.shade700)),
            const SizedBox(height: 6),

            // Location Row
            if (coordinates != null && coordinates != 'No location')
              Row(
                children: [
                  const Icon(Icons.location_on, size: 12, color: _primaryColor),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      coordinates!,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 4),
            // Time
            Text(
              _formatDateTime(timestamp),
              style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
            ),
          ],
        ),
        isThreeLine: true,
      ),
    );
  }

  IconData _getIconForAnimalType(String type) {
    // Check using contains() to handle "Injured Dog", "Stray Cat", etc.
    if (type.contains('Dog')) {
      return Icons.pets;
    } else if (type.contains('Cat')) {
      return Icons.cruelty_free; // Or Icons.pets if specific cat icon unavailable
    } else if (type.contains('Bird')) {
      return Icons.flutter_dash;
    }
    return Icons.warning_amber_rounded; // Default for 'Other'
  }

  String _formatDateTime(DateTime dt) {
    final now = DateTime.now();
    final difference = now.difference(dt);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hr ago';
    } else {
      return '${dt.day}/${dt.month}/${dt.year}';
    }
  }
}