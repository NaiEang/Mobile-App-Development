// lib/screens/selfie_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class SelfieScreen extends StatefulWidget {
  const SelfieScreen({super.key});

  @override
  State<SelfieScreen> createState() => _SelfieScreenState();
}

class _SelfieScreenState extends State<SelfieScreen> {
  CameraController? _controller;
  String? _capturedPath;
  bool _isInitializing = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  // TODO 1: In initState, find FRONT lens from availableCameras()
  // TODO 2: Init controller with ResolutionPreset.medium
  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();
      
      // Look for the front-facing camera
      final frontCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.front,
        orElse: () => throw Exception('Front camera not found'),
      );

      final controller = CameraController(
        frontCamera,
        ResolutionPreset.medium,
        enableAudio: false, // Audio not needed for still selfies
      );

      _controller = controller;
      await controller.initialize();
      
      if (mounted) {
        setState(() {
          _isInitializing = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isInitializing = false;
          _errorMessage = e.toString();
        });
      }
    }
  }

  // Handle taking the photo
  Future<void> _takePicture() async {
    if (_controller == null || !_controller!.value.isInitialized) return;

    try {
      final XFile photo = await _controller!.takePicture();
      setState(() {
        _capturedPath = photo.path;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error taking picture: $e')),
      );
    }
  }

  // TODO 4: On Save, copy file to docs dir and Navigator.pop with path
  Future<void> _savePicture() async {
    if (_capturedPath == null) return;

    try {
      final File savedImage = File(_capturedPath!);
      
      // Get the application documents directory
      final directory = await getApplicationDocumentsDirectory();
      
      // Generate a unique filename using a timestamp
      final String fileName = 'selfie_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final String targetPath = p.join(directory.path, fileName);
      
      // Copy the temporary camera file to permanent documents storage
      final File permanentFile = await savedImage.copy(targetPath);

      if (mounted) {
        // Return the permanent path to the previous screen
        Navigator.pop(context, permanentFile.path);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving picture: $e')),
      );
    }
  }

  // TODO 5: Dispose controller properly
  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Selfie Camera')),
      backgroundColor: Colors.black,
      body: _buildBody(),
    );
  }

  // TODO 3: Build preview vs image capture UI logic
  Widget _buildBody() {
    if (_isInitializing) {
      return const Center(child: CircularProgressIndicator(color: Colors.white));
    }

    if (_errorMessage != null) {
      return Center(
        child: Text(
          _errorMessage!,
          style: const TextStyle(color: Colors.white),
        ),
      );
    }

    // Camera Preview Mode
    if (_capturedPath == null) {
      if (_controller == null || !_controller!.value.isInitialized) {
        return const Center(child: Text('Camera unavailable', style: TextStyle(color: Colors.white)));
      }

      return Column(
        children: [
          Expanded(
            child: Center(
              child: CameraPreview(_controller!),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Center(
              child: FloatingActionButton(
                backgroundColor: Colors.white,
                onPressed: _takePicture,
                child: const Icon(Icons.camera_alt, color: Colors.black),
              ),
            ),
          ),
        ],
      );
    } 
    
    // Preview Captured Image Mode
    else {
      return Column(
        children: [
          Expanded(
            child: Center(
              child: Image.file(
                File(_capturedPath!),
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[800]),
                  onPressed: () {
                    setState(() {
                      _capturedPath = null; // Clears the path to trigger Retake
                    });
                  },
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  label: const Text('Retake', style: TextStyle(color: Colors.white)),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: _savePicture,
                  icon: const Icon(Icons.check, color: Colors.white),
                  label: const Text('Save', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ],
      );
    }
  }
}