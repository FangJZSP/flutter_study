/// Hero + video_player 转场 Demo。
///
/// ## 帧切换时如何保留播放状态？
///
/// 1. **VideoPlayerController 跨路由存活**
///    在列表页 State 中创建 controller，push 详情页时通过构造函数传入同一实例。
///    详情页不得 `VideoPlayerController.asset(...)` 新建 controller。
///
/// 2. **Hero 只负责视觉转场**
///    Hero 在源/目标 Widget 树之间做几何插值动画，不持有播放进度或播放/暂停状态。
///    播放状态由 controller 的 `value.position`、`value.isPlaying` 持续维护。
///
/// 3. **生命周期覆盖 push/pop**
///    push 期间列表页仍 mounted，controller 仅在列表页 `dispose` 时释放，
///    因此转场过程中不会 re-initialize，视频连续播放。
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'hero_video_constants.dart';
import 'hero_video_middle_page.dart';
import 'hero_video_player.dart';

class HeroVideoListPage extends StatefulWidget {
  const HeroVideoListPage({super.key});

  @override
  State<HeroVideoListPage> createState() => _HeroVideoListPageState();
}

class _HeroVideoListPageState extends State<HeroVideoListPage> {
  late final VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(HeroVideoConstants.assetPath)
      ..initialize().then((_) {
        if (mounted) setState(() {});
        _controller.play();
        _controller.setLooping(true);
      });
    _controller.addListener(_onControllerUpdate);
  }

  void _onControllerUpdate() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    _controller.dispose();
    super.dispose();
  }

  void _openMiddlePage() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HeroVideoMiddlePage(controller: _controller),
      ),
    );
  }

  void _togglePlayPause() {
    if (!_controller.value.isInitialized) return;
    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final initialized = _controller.value.isInitialized;
    final position = initialized ? _controller.value.position : Duration.zero;
    final duration = initialized ? _controller.value.duration : Duration.zero;

    return Scaffold(
      appBar: AppBar(title: const Text('Hero 视频转场')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '路径：列表 → 中间页（悬浮窗）→ 详情；全程共享 Controller，播放不中断。',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: _openMiddlePage,
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HeroVideoPlayer(
                    heroTag: HeroVideoConstants.heroTag,
                    controller: _controller,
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
                            _controller.value.isPlaying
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
                        const Text('点击进入中间页 →'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
