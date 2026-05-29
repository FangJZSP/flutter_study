import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'hero_video_constants.dart';
import 'hero_video_player.dart';

/// 详情页：复用列表页传入的 [controller]，不新建 VideoPlayerController。
class HeroVideoDetailPage extends StatelessWidget {
  const HeroVideoDetailPage({
    super.key,
    required this.controller,
    this.heroTag = HeroVideoConstants.heroTag,
  });

  final VideoPlayerController controller;
  final String heroTag;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('视频详情'),
      ),
      body: Center(
        child: HeroVideoPlayer(
          heroTag: heroTag,
          controller: controller,
        ),
      ),
    );
  }
}
