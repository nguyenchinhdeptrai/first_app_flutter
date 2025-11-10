import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtherFile extends StatefulWidget {
  const OtherFile({super.key});
  @override
  State<OtherFile> createState() => _OtherFileState();
}

class _OtherFileState extends State<OtherFile> {
  //text
  // String textContent = 'Loading...';

  //json
  Map<String, dynamic> jsonData = {};

  @override
  void initState() {
    super.initState();
    // loadText();
    loadJson();
  }

  //text
  // Future<void> loadText() async {
  //   String content = await rootBundle.loadString('assets/my_text.txt');
  //   setState(() {
  //     textContent = content;
  //   });
  // }

  //json
  Future<void> loadJson() async {
    String jsonString = await rootBundle.loadString('assets/data.json');
    jsonData = json.decode(jsonString);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Other files demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Name: ${jsonData['name']}'),
            Text('Name: ${jsonData['version']}'),
          ],
        ),
      ),
    );
  }
}
