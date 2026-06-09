// lib/models/geo_photo.dart
import 'package:hive/hive.dart';

class GeoPhoto extends HiveObject {
  final String imagePath;
  final double latitude;
  final double longitude;
  final DateTime timestamp;

  GeoPhoto({
    required this.imagePath,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'imagePath': imagePath,
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory GeoPhoto.fromMap(Map<dynamic, dynamic> map) {
    return GeoPhoto(
      imagePath: map['imagePath'] as String,
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
      timestamp: DateTime.parse(map['timestamp'] as String),
    );
  }
}