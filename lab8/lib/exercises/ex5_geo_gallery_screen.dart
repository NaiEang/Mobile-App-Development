// lib/screens/geo_gallery_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';
import '../models/geo_photo.dart';

class GeoGalleryScreen extends StatelessWidget {
  const GeoGalleryScreen({super.key});

  // TODO 3: Use url_launcher to open maps URL
  Future<void> _launchMap(double lat, double lng) async {
    // Standard cross-platform format mapping query
    final String urlString = 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
    final Uri url = Uri.parse(urlString);

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        throw 'Could not launch map application';
      }
    } catch (e) {
      debugPrint('Error launching map: $e');
    }
  }

  // TODO 4: Long-press → AlertDialog "Delete this photo?" → box.deleteAt(index)
  void _showDeleteDialog(BuildContext context, Box box, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Photo?'),
        content: const Text('Are you sure you want to permanently remove this geo-tagged entry?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            onPressed: () async {
              await box.deleteAt(index);
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Geo-Tagged Gallery'),
        centerTitle: true,
      ),
      // TODO 1: ValueListenableBuilder on Hive.box('photos').listenable()
      body: ValueListenableBuilder(
        valueListenable: Hive.box('photos').listenable(),
        builder: (context, Box box, _) {
          if (box.isEmpty) {
            // TODO 5: Empty state: Center with prompt
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: Text(
                  'No photos yet — tap + to capture',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
            );
          }

          // TODO 2: ListView.builder of cards
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: box.length,
            itemBuilder: (context, index) {
              final rawMap = box.getAt(index) as Map;
              final photo = GeoPhoto.fromMap(rawMap);
              
              // Formatting the date style dynamically (e.g., Jun 09, 2026 • 23:09)
              final String formattedDate = DateFormat('MMM dd, yyyy • HH:mm').format(photo.timestamp);

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                clipBehavior: Clip.antiAlias,
                elevation: 3,
                child: InkWell(
                  onLongPress: () => _showDeleteDialog(context, box, index),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // - Image.file(File(photo.imagePath))
                      Container(
                        height: 200,
                        color: Colors.grey[300],
                        child: Image.file(
                          File(photo.imagePath),
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Center(
                            child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // - lat / lng (formatted to 4 decimals)
                                  Text(
                                    '📍 Lat: ${photo.latitude.toStringAsFixed(4)}, Lng: ${photo.longitude.toStringAsFixed(4)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  // - Formatted DateTime
                                  Text(
                                    formattedDate,
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // - Button "View on Map"
                            ElevatedButton.icon(
                              onPressed: () => _launchMap(photo.latitude, photo.longitude),
                              icon: const Icon(Icons.map, size: 16),
                              label: const Text('View on Map'),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}