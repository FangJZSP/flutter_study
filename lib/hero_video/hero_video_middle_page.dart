/// 中间页：演示应用内悬浮窗，共享列表页传入的 [VideoPlayerController]。
///
/// 小窗通过 [HeroVideoFloatingOverlay] 插入 App 级 [Overlay]，
/// 与 body 内的 ListView 布局解耦；不重建 Controller，同一时刻仅一处渲染 VideoPlayer。
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'hero_video_constants.dart';
import 'hero_video_detail_page.dart';
import 'hero_video_floating_overlay.dart';
import 'hero_video_player.dart';

class HeroVideoMiddlePage extends StatefulWidget {
  const HeroVideoMiddlePage({
    super.key,
    required this.controller,
  });

  final VideoPlayerController controller;

  @override
  State<HeroVideoMiddlePage> createState() => _HeroVideoMiddlePageState();
}

class _HeroVideoMiddlePageState extends State<HeroVideoMiddlePage> {
  final HeroVideoFloatingOverlay _floatingOverlay = HeroVideoFloatingOverlay();
  bool _isFloatingMode = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerUpdate);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerUpdate);
    _floatingOverlay.dispose();
    super.dispose();
  }

  void _onControllerUpdate() {
    if (mounted) setState(() {});
  }

  void _showFloatingOverlay() {
    _floatingOverlay.show(
      context: context,
      controller: widget.controller,
      onClose: _closeFloatingWindow,
      onOpenDetail: _openDetail,
    );
  }

  void _enterFloatingMode() {
    setState(() => _isFloatingMode = true);
    _showFloatingOverlay();
  }

  void _closeFloatingWindow() {
    _floatingOverlay.hide();
    setState(() {});
  }

  void _reopenFloatingWindow() {
    _showFloatingOverlay();
    setState(() {});
  }

  void _openDetail() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HeroVideoDetailPage(controller: widget.controller),
      ),
    );
  }

  void _togglePlayPause() {
    final controller = widget.controller;
    if (!controller.value.isInitialized) return;
    if (controller.value.isPlaying) {
      controller.pause();
    } else {
      controller.play();
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final initialized = controller.value.isInitialized;
    final position = initialized ? controller.value.position : Duration.zero;
    final duration = initialized ? controller.value.duration : Duration.zero;
    final isFloatingVisible = _floatingOverlay.isShowing;
    final showEmbeddedVideo = !_isFloatingMode || !isFloatingVisible;

    return Scaffold(
      appBar: AppBar(
        title: const Text('中间页 · 悬浮窗'),
        actions: [
          if (_isFloatingMode && !isFloatingVisible)
            IconButton(
              tooltip: '重新打开小窗',
              onPressed: _reopenFloatingWindow,
              icon: const Icon(Icons.picture_in_picture_alt),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '向下滚动浏览内容；小窗通过 Overlay 浮在页面之上。',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 12),
          if (showEmbeddedVideo) ...[
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HeroVideoPlayer(
                    heroTag: HeroVideoConstants.heroTag,
                    controller: controller,
                    useHero: showEmbeddedVideo,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(4),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: initialized ? _togglePlayPause : null,
                          icon: Icon(
                            controller.value.isPlaying
                                ? Icons.pause
                                : Icons.play_arrow,
                          ),
                        ),
                        Text(
                          initialized
                              ? '${_formatDuration(position)} / ${_formatDuration(duration)}'
                              : '加载中...',
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: initialized ? _enterFloatingMode : null,
                          icon: const Icon(Icons.picture_in_picture_alt),
                          label: const Text('小窗播放'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          for (var i = 0; i < 20; i++)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(child: Text('${i + 1}')),
                title: Text('推荐内容 ${i + 1}'),
                subtitle: const Text('滚动列表时，Overlay 小窗保持在顶层'),
              ),
            ),
          OutlinedButton.icon(
            onPressed: _openDetail,
            icon: const Icon(Icons.fullscreen),
            label: const Text('进入详情全屏（Hero 转场）'),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
