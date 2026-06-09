// lib/screens/gallery_screen.dart
import 'package:flutter/material.dart';
import 'detailScreen.dart';

class GalleryScreen extends StatelessWidget {
  final List<String> imageUrls; // any 12 sample image URLs

  const GalleryScreen({super.key, required this.imageUrls});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Photo Gallery'),
      ),
      // TODO 1: GridView.builder with crossAxisCount: 3
      body: GridView.builder(
        padding: const EdgeInsets.all(4.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 4.0,
          mainAxisSpacing: 4.0,
        ),
        itemCount: imageUrls.length,
        itemBuilder: (context, index) {
          final url = imageUrls[index];
          final tag = 'img-$index';

          return GestureDetector(
            // TODO 3: On tap → Navigator.push to DetailScreen(url, tag: 'img-$index')
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(url: url, tag: tag),
                ),
              );
            },
            // TODO 2: Wrap each Image.network in: Hero(tag: 'img-$index', ...)
            child: Hero(
              tag: tag,
              child: Image.network(
                url,
                fit: BoxFit.cover,
                // Optional: Show loading indicator for better user experience
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
              ),
            ),
          );
        },
      ),
    );
  }
}