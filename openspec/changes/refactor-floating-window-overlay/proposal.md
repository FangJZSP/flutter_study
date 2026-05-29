## Why

当前小窗播放通过中间页 `Stack` + `Positioned` 实现，悬浮层与页面 body 耦合，布局边界依赖 `LayoutBuilder` 约束。改用 Flutter `Overlay` / `OverlayEntry` 更符合「全局悬浮层」语义，便于独立管理插入/移除生命周期，也为后续跨页面小窗扩展打基础。

## What Changes

- 将 `HeroVideoFloatingPlayer` 从 `Positioned` 子组件改为 `OverlayEntry` 渲染
- 新增悬浮窗控制器（如 `HeroVideoFloatingOverlay`），封装 `insert` / `remove` / `markNeedsBuild`
- 重构 `HeroVideoMiddlePage`：移除 body 内 `Stack` 顶层悬浮分支，改为进入小窗模式时向 `Overlay.of(context)` 插入 entry
- 保留现有交互：拖动、关闭、重开、点击 Hero 进详情、共享 `VideoPlayerController`
- 更新注释，说明 Overlay 实现原理

## Capabilities

### New Capabilities

（无）

### Modified Capabilities

- `hero-video-floating-window`: 悬浮窗实现机制由 Stack/Positioned 改为 Overlay/OverlayEntry；对外行为与需求保持不变。

## Impact

- **代码**: `hero_video_floating_player.dart`、`hero_video_middle_page.dart`；可能新增 `hero_video_floating_overlay.dart`
- **依赖**: 无新增
- **行为**: 用户可见功能不变；悬浮层渲染层级更独立于 ListView 布局
