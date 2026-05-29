## Why

现有 Hero 视频 Demo 从列表页直接进入详情页，缺少「浏览其他内容时视频以小窗继续播放」的典型场景。增加中间页并支持应用内悬浮窗，可演示在页面切换与布局变化下仍通过共享 `VideoPlayerController` 保持播放连续性的完整链路。

## What Changes

- 在列表页与详情页之间新增**中间页**（`HeroVideoMiddlePage`）
- 中间页提供**可拖拽的应用内悬浮窗**，复用同一 `VideoPlayerController` 播放视频
- 调整导航路径：列表 → 中间页 → 详情（列表不再直接 push 详情）
- 中间页支持：展开/收起悬浮窗、进入详情（Hero 转场）、返回列表
- 悬浮窗与 Hero 转场共用独立 `heroTag`（与详情 Hero 区分，避免 tag 冲突）
- 不引入新的第三方依赖（纯 Flutter `Overlay` / `Stack` 实现）

## Capabilities

### New Capabilities

- `hero-video-floating-window`: 中间页内的可拖拽悬浮视频窗，共享 Controller、可切换显示状态并与详情页 Hero 转场衔接。

### Modified Capabilities

- `hero-video-transition`: 导航链路由「列表 → 详情」改为「列表 → 中间页 → 详情」；Controller 持有与传递范围扩展至中间页。

## Impact

- **代码**: `lib/hero_video/` 新增中间页、悬浮窗组件；修改 `hero_video_list_page.dart` 跳转目标
- **依赖**: 无新增
- **体验**: 用户可在中间页滚动浏览模拟内容，同时以小窗继续观看视频
