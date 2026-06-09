// lib/screens/detail_screen.dart
import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String url;
  final String tag;

  const DetailScreen({super.key, required this.url, required this.tag});

  @override
  Widget build(BuildContext context) {
    // TODO 4: Scaffold with InteractiveViewer wrapping the Hero(tag: tag, ...)
    return Scaffold(
      backgroundColor: Colors.black, // Dark background makes images pop
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const CloseButton(color: Colors.white), // Standard close button
        // TODO 5: Add a close button that pops the route — Hero animates back
        // (Note: CloseButton automatically calls Navigator.maybePop / Navigator.pop)
      ),
      extendBodyBehindAppBar: true,
      body: Center(
        child: InteractiveViewer(
          clipBehavior: Clip.none, // Allows zooming without strict clipping boundaries
          minScale: 1.0,
          maxScale: 4.0, // Allows users to pinch-to-zoom up to 4x
          child: Hero(
            tag: tag,
            child: Image.network(
              url,
              fit: BoxFit.contain, // Maintain aspect ratio in full screen
            ),
          ),
        ),
      ),
    );
  }
}