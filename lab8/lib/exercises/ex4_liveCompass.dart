// lib/screens/compass_screen.dart
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class CompassScreen extends StatefulWidget {
  const CompassScreen({super.key});

  @override
  State<CompassScreen> createState() => _CompassState();
}

class _CompassState extends State<CompassScreen> {
  double _heading = 0; // radians
  StreamSubscription? _sub;
  
  // Used to throttle the updates to <= 20 FPS (1000ms / 20 = 50ms interval)
  int _lastUpdateTime = 0;
  static const int _throttleIntervalMs = 50; 

  @override
  void initState() {
    super.initState();
    
    // TODO 1: Subscribe to magnetometerEventStream() in initState
    // TODO 5: Throttle ≤ 20 fps for smoothness
    _sub = magnetometerEventStream().listen((MagnetometerEvent event) {
      final int currentTime = DateTime.now().millisecondsSinceEpoch;
      
      if (currentTime - _lastUpdateTime >= _throttleIntervalMs) {
        _lastUpdateTime = currentTime;
        
        // Calculate heading using atan2
        final double heading = math.atan2(event.y, event.x);
        
        if (mounted) {
          setState(() {
            _heading = heading;
          });
        }
      }
    });
  }

  // TODO 4: Cancel subscription in dispose()
  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO 3: Convert heading to degrees for display
    // Adding 360 and using modulo 360 ensures the range sits nicely between 0° and 359°
    final double degrees = (_heading * 180 / math.pi + 360) % 360;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Compass'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Displaying the textual degree indicator
            Text(
              '${degrees.toStringAsFixed(0)}°',
              style: const TextStyle(
                fontSize: 48, 
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 48),
            
            // TODO 2: Transform.rotate(angle: -_heading) wrapping an arrow Icon
            // We animate the rotation container over a short duration so it feels ultra-fluid
            AnimatedRotation(
              turns: -_heading / (2 * math.pi),
              duration: const Duration(milliseconds: 100),
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.primaryContainer,
                ),
                child: Icon(
                  Icons.navigation, // A clean arrow icon pointed straight up natively
                  size: 100,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'North is pointing up on the dial',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}