import 'package:flutter/material.dart';

import 'hero_video_list_page.dart';

void main() {
  runApp(const HeroVideoApp());
}

class HeroVideoApp extends StatelessWidget {
  const HeroVideoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hero Video Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HeroVideoListPage(),
    );
  }
}
