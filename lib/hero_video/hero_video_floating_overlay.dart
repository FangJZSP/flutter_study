import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'hero_video_constants.dart';
import 'hero_video_floating_player.dart';

/// 通过 [OverlayEntry] 管理小窗播放的生命周期。
///
/// 小窗插入 App 级 [Overlay]，与中间页 body 的 ListView 布局解耦。
/// 不创建或销毁 [VideoPlayerController]，仅负责 overlay 的 show / hide / dispose。
class HeroVideoFloatingOverlay {
  OverlayEntry? _entry;
  Offset _offset = Offset.zero;
  bool _hasInitialOffset = false;

  bool get isShowing => _entry != null;

  void show({
    required BuildContext context,
    required VideoPlayerController controller,
    required VoidCallback onClose,
    required VoidCallback onOpenDetail,
    String heroTag = HeroVideoConstants.heroTag,
  }) {
    if (_entry != null) {
      _entry!.markNeedsBuild();
      return;
    }

    _entry = OverlayEntry(
      builder: (overlayContext) {
        final mediaQuery = MediaQuery.of(overlayContext);
        final screenSize = mediaQuery.size;
        final padding = mediaQuery.padding;

        if (!_hasInitialOffset) {
          _offset = _defaultOffset(screenSize, padding);
          _hasInitialOffset = true;
        }

        return Positioned(
          left: _offset.dx,
          top: _offset.dy,
          width: HeroVideoConstants.floatingWidth,
          height: HeroVideoConstants.floatingHeight,
          child: HeroVideoFloatingPlayer(
            controller: controller,
            heroTag: heroTag,
            onClose: onClose,
            onOpenDetail: onOpenDetail,
            onPanDelta: (delta) {
              _offset = _clampOffset(
                _offset + delta,
                screenSize: screenSize,
                padding: padding,
              );
              _entry?.markNeedsBuild();
            },
          ),
        );
      },
    );

    Overlay.of(context).insert(_entry!);
  }

  void hide() {
    _entry?.remove();
    _entry = null;
  }

  void dispose() {
    hide();
  }

  Offset _defaultOffset(Size screenSize, EdgeInsets padding) {
    return Offset(
      screenSize.width -
          padding.right -
          HeroVideoConstants.floatingWidth -
          HeroVideoConstants.floatingMargin,
      screenSize.height -
          padding.bottom -
          HeroVideoConstants.floatingHeight -
          HeroVideoConstants.floatingMargin,
    );
  }

  Offset _clampOffset(
    Offset next, {
    required Size screenSize,
    required EdgeInsets padding,
  }) {
    final minX = padding.left + HeroVideoConstants.floatingMargin;
    final minY = padding.top + HeroVideoConstants.floatingMargin;
    final maxX = screenSize.width -
        padding.right -
        HeroVideoConstants.floatingWidth -
        HeroVideoConstants.floatingMargin;
    final maxY = screenSize.height -
        padding.bottom -
        HeroVideoConstants.floatingHeight -
        HeroVideoConstants.floatingMargin;

    return Offset(
      next.dx.clamp(minX, maxX),
      next.dy.clamp(minY, maxY),
    );
  }
}
