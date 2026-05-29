import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'hero_video_constants.dart';
import 'hero_video_player.dart';

/// Overlay 层内的小窗 UI（不含 [Positioned]，由 [HeroVideoFloatingOverlay] 定位）。
///
/// 不创建或销毁 [VideoPlayerController]，仅渲染 [VideoPlayer] 与交互控件。
class HeroVideoFloatingPlayer extends StatefulWidget {
  const HeroVideoFloatingPlayer({
    super.key,
    required this.controller,
    required this.onClose,
    required this.onOpenDetail,
    required this.onPanDelta,
    this.heroTag = HeroVideoConstants.heroTag,
  });

  final VideoPlayerController controller;
  final String heroTag;
  final VoidCallback onClose;
  final VoidCallback onOpenDetail;
  final ValueChanged<Offset> onPanDelta;

  @override
  State<HeroVideoFloatingPlayer> createState() => _HeroVideoFloatingPlayerState();
}

class _HeroVideoFloatingPlayerState extends State<HeroVideoFloatingPlayer> {
  bool _didDrag = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAlias,
      child: GestureDetector(
        onPanStart: (_) => _didDrag = false,
        onPanUpdate: (details) {
          _didDrag = true;
          widget.onPanDelta(details.delta);
        },
        onTap: () {
          if (!_didDrag) widget.onOpenDetail();
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            HeroVideoPlayer(
              heroTag: widget.heroTag,
              controller: widget.controller,
            ),
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                iconSize: 20,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black54,
                  foregroundColor: Colors.white,
                ),
                onPressed: widget.onClose,
                icon: const Icon(Icons.close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
