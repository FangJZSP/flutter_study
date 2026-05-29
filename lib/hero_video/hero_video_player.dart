import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/// 可复用的 Hero 视频组件，接收外部 [controller]，不在内部创建或销毁。
///
/// Hero 如何利用 Widget / Element / RenderObject 三棵树完成转场，见：
/// `docs/hero_three_trees_analysis.md`
class HeroVideoPlayer extends StatelessWidget {
  const HeroVideoPlayer({
    super.key,
    required this.heroTag,
    required this.controller,
    this.aspectRatio,
    this.borderRadius,
    this.useHero = true,
  });

  final String heroTag;
  final VideoPlayerController controller;
  final double? aspectRatio;
  final BorderRadius? borderRadius;
  final bool useHero;

  @override
  Widget build(BuildContext context) {
    if (!controller.value.isInitialized) {
      return const AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final ratio = aspectRatio ?? controller.value.aspectRatio;
    final video = AspectRatio(
      aspectRatio: ratio,
      child: VideoPlayer(controller),
    );

    final content = borderRadius == null
        ? video
        : ClipRRect(borderRadius: borderRadius!, child: video);

    if (!useHero) {
      return Material(type: MaterialType.transparency, child: content);
    }

    return Hero(
      tag: heroTag,
      child: Material(
        type: MaterialType.transparency,
        child: content,
      ),
    );
  }
}
