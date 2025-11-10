import 'package:flutter/material.dart';
import 'package:my_first_app/widget/showpdf_screen.dart';
// import 'package:my_first_app/widget/audio_screen.dart';
// import 'package:my_first_app/widget/video_screen.dart';
// import 'package:my_first_app/widget/file_types.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ShowPdfScreen(),
    );
  }
}

