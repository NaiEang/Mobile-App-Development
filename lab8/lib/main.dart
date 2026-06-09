// import 'package:flutter/material.dart';
// import 'exercises/ex1_expandablecard.dart';
// import 'exercises/ex2_imageDetail.dart';

// void main() {
//   runApp(const MainApp());
// }

// class MainApp extends StatelessWidget {
//   const MainApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: Scaffold(
//         body: Center(
//           child: GalleryScreen(
//             imageUrls: [
//               'https://picsum.photos/id/1011/200/200',
//               'https://picsum.photos/id/1012/200/200',
//               'https://picsum.photos/id/1013/200/200',
//               'https://picsum.photos/id/1014/200/200',
//               'https://picsum.photos/id/1015/200/200',
//               'https://picsum.photos/id/1016/200/200',
//               'https://picsum.photos/id/1018/200/200',
//               'https://picsum.photos/id/1020/200/200',
//               'https://picsum.photos/id/1021/200/200',
//               'https://picsum.photos/id/1022/200/200',
//               'https://picsum.photos/id/1023/200/200',
//               'https://picsum.photos/id/1024/200/200',
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// ex5
// lib/main.dart
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'exercises/ex5_geo_gallery_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  // Open the target gallery photo database configuration box
  await Hive.openBox('photos');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Geo Photo Tracker',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const GeoGalleryScreen(),
    );
  }
}