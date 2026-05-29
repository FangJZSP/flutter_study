## Why

在列表/详情等页面切换时，视频常因 Widget 树重建而重新初始化，导致播放进度、播放/暂停状态丢失。本变更在 `lib/` 中新增 Hero + `video_player` 示例，演示如何在页面转场（帧切换）时通过共享 `VideoPlayerController` 与 Hero 动画保持连续播放体验，并附带说明文档解答实现原理。

## What Changes

- 在 `lib/` 下新增 Hero 视频转场示例模块（列表页缩略图 → 详情页全屏）
- 使用 `video_player: ^2.11.1` 播放本地资源 `assets/video/king.mp4`
- 在 `pubspec.yaml` 中声明 `video_player` 版本约束并注册视频 asset
- 提供可运行的 Demo 入口及注释/说明，解释「帧切换时如何保留播放状态」
- 不修改现有 `scroll_observe` 等模块的业务逻辑

## Capabilities

### New Capabilities

- `hero-video-transition`: Hero 包裹的 `VideoPlayer` 在路由转场时保持同一 `VideoPlayerController` 实例，避免重建导致的状态丢失；包含列表/详情 UI、导航与状态保持约束。

### Modified Capabilities

（无）

## Impact

- **代码**: 新增 `lib/hero_video/`（或类似目录）下的 Demo 页面与共享 Controller 组件
- **依赖**: `pubspec.yaml` 将 `video_player` 固定为 `^2.11.1`
- **资源**: `assets/video/king.mp4` 需在 `flutter.assets` 中注册
- **运行**: 需通过 Demo 路由或临时修改 `main.dart` 入口验证（实现阶段决定具体挂载方式）
