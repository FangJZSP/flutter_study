## Context

项目是 Flutter 学习仓库，`lib/` 下已有 `video_player` 用法（如 `scroll_observe/.../video_widget.dart`），但仅用于网络视频列表自动播放，未覆盖 Hero 转场与 Controller 生命周期管理。本地资源 `assets/video/king.mp4` 已存在，尚未在 `pubspec.yaml` 注册。`video_player` 当前未锁版本，需升级为 `^2.11.1`。

Hero 动画本身只负责 Widget 几何与视觉插值；**播放状态**（进度、播放/暂停）由 `VideoPlayerController` 持有。若转场时在源/目标页面各自 `new VideoPlayerController` 并 `dispose`，转场结束后会重新初始化，状态必然丢失。

## Goals / Non-Goals

**Goals:**

- 提供可运行的 Hero 视频转场 Demo：列表缩略图 → 点击进入详情全屏
- 转场前后使用**同一** `VideoPlayerController` 实例，转场过程中视频连续播放
- 在代码注释或 README 片段中说明「帧切换保留播放状态」的原理
- 遵循项目现有 Demo 风格（独立目录、自包含页面）

**Non-Goals:**

- 不实现通用视频播放器框架或 Provider/Riverpod 全局状态方案（除非 Demo 最小需要）
- 不支持多视频并发、画中画、后台播放
- 不改造现有 `scroll_observe` 视频模块
- 不处理 Hero 与 `PageRouteBuilder` 自定义转场的全部边界情况（仅 Material 标准 push/pop）

## Decisions

### 1. Controller 所有权：父级 StatefulWidget 持有

**选择**: 在列表页 State（或独立的 `HeroVideoScope` StatefulWidget）中创建并持有 `VideoPlayerController`，通过构造函数/`InheritedWidget`/回调传给子 Widget。

**理由**: Hero 只迁移 `VideoPlayer` 子树；Controller 放在 Hero **外部**且生命周期覆盖 push/pop 全程，源页 dispose 前不会被销毁。

**备选**: 在详情页创建 Controller → 转场前无法共享，拒绝。

### 2. Hero tag 与 VideoPlayer 结构

**选择**: 列表与详情使用相同 `heroTag`（如 `'hero-video-king'`），Hero 子节点为 `AspectRatio` + `VideoPlayer(controller)`；详情页额外包裹 `Material(type: transparent)` 避免 Hero 飞行时矩形裁剪问题。

**理由**: 与 Flutter 官方 Hero + 视频示例一致；tag 唯一即可匹配飞行对象。

### 3. 路由与页面结构

**选择**: `HeroVideoListPage` 为入口；点击卡片 `Navigator.push` 到 `HeroVideoDetailPage`，通过构造函数传入同一 `VideoPlayerController`（及可选 `heroTag`）。

**理由**: 显式传参最直观，便于阅读「状态如何保留」；学习 Demo 优先可读性。

**备选**: `Provider` 按 tag 查找 Controller → 抽象更重，本变更不采用。

### 4. 资源与依赖

**选择**:

- `pubspec.yaml`: `video_player: ^2.11.1`
- Asset: `assets/video/king.mp4`
- Controller: `VideoPlayerController.asset('assets/video/king.mp4')`

**理由**: 与用户指定版本、资源路径一致（实际文件位于 `assets/video/king.mp4`）。

### 5. 播放状态保留机制（设计说明核心）

| 层级 | 转场时行为 |
|------|------------|
| `VideoPlayerController` | 单例跨路由存活；`value.position`、`isPlaying` 持续更新 |
| `VideoPlayer` Widget | Hero 在源/目标树间复用同一 Element 子树（相同 controller） |
| Hero 动画 | 仅改变 layout/clip/transform，不触发 Controller 重建 |
| 列表页 State | push 期间仍 mounted（默认），pop 前不 dispose controller |

**关键代码约束**:

- 详情页 **不得** `VideoPlayerController.asset(...)` 新建实例
- 列表页在 `dispose` 中才 `controller.dispose()`
- 可选：详情页 `WillPopScope`/`PopScope` 无需暂停，以保持返回后连续播放

### 6. Demo 入口

**选择**: 新增 `lib/hero_video/hero_video_demo.dart` 导出 `HeroVideoListPage`；在文件头注释说明如何临时设为 `main.dart` 的 `home`，或提供 `hero_video_main.dart` 独立入口（实现阶段二选一，优先注释说明以减少改动 `main.dart`）。

## Risks / Trade-offs

- **[Risk] 列表页 pop 后 Controller 仍占用内存** → 仅在列表页 dispose；若需多视频扩展应引入缓存池（Non-Goal）
- **[Risk] Hero 与不同 aspect ratio 布局导致飞行变形** → 列表/详情使用相同 `AspectRatio` 或 `FittedBox` 策略
- **[Risk] iOS/Android 平台转场时偶发一帧黑屏** → 使用 `Material(transparent)` + 确保 `controller.value.isInitialized` 后再展示
- **[Trade-off] 显式传递 Controller** → 页面耦合略高，但利于教学说明

## Migration Plan

1. 更新 `pubspec.yaml`（依赖 + asset）
2. 运行 `flutter pub get`
3. 新增 `lib/hero_video/` 模块
4. 本地运行 Demo 验证：播放中 push → 转场中不中断 → pop 后进度连续

无生产迁移；回滚即删除新目录并还原 `pubspec.yaml`。

## Open Questions

- 是否在 `main.dart` 直接挂载 Demo：实现时若用户无偏好，采用文件内注释说明切换 home，不默认改 main。
