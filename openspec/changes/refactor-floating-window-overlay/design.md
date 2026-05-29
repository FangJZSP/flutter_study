## Context

`lib/hero_video/` 已实现中间页小窗播放：`HeroVideoMiddlePage` 在 `Stack` 顶层放置 `HeroVideoFloatingPlayer`（`Positioned`）。功能完整，但悬浮窗与页面 body 共享同一布局树，边界计算依赖 `LayoutBuilder` 的 `constraints`。

用户要求改为 **Overlay** 实现，以体现 Flutter 原生悬浮层机制。

## Goals / Non-Goals

**Goals:**

- 小窗通过 `OverlayEntry` 插入 `Overlay`，与中间页 ListView 解耦
- 封装 overlay 生命周期：显示时 `insert`，关闭/dispose 时 `remove`
- 保持拖动、关闭/重开、Hero 进详情、Controller 共享等行为不变
- 注释说明 Overlay 相对 Stack 的优势

**Non-Goals:**

- 不改变导航路径（列表 → 中间页 → 详情）
- 不实现跨路由全局小窗（小窗仍绑定中间页生命周期）
- 不引入第三方悬浮窗库

## Decisions

### 1. Overlay 管理类：`HeroVideoFloatingOverlay`

**选择**: 新建 `HeroVideoFloatingOverlay`（或同名 helper），持有 `OverlayEntry?`，提供：

```dart
void show(OverlayState overlay, {...});
void hide();  // remove entry, 保留状态供 reopen
void dispose(); // page dispose 时彻底清理
void markNeedsBuild(); // 拖动时更新位置
```

**理由**: 将 Overlay 生命周期从页面 State 中分离，避免 `OverlayEntry` 泄漏。

### 2. OverlayEntry builder 内容

**选择**: Entry 的 builder 返回 `Positioned` + 原悬浮窗 UI（Material + GestureDetector + HeroVideoPlayer + 关闭按钮），坐标使用 `Offset` 状态。

**理由**: Overlay 层内仍用 `Positioned` 定位；变化点是挂载位置从 page Stack 移到 app Overlay。

### 3. 边界与尺寸

**选择**: 使用 `MediaQuery.sizeOf(context)` + `MediaQuery.padding` 计算可拖动区域（全屏 overlay 坐标系），替代 `LayoutBuilder constraints`。

**理由**: Overlay 覆盖整个屏幕（含 AppBar 区域上方），需减去 safe area；比 body 局部 Stack 更接近真实悬浮窗。

### 4. 中间页结构调整

**选择**:

- body 仅保留 `ListView`（去掉 Stack 与 `HeroVideoFloatingPlayer` 分支）
- `_enterFloatingMode` → 调用 overlay.show
- `_closeFloatingWindow` → overlay.hide
- `_reopenFloatingWindow` → overlay.show
- `dispose` → overlay.dispose

**理由**: 简化页面 build 树；小窗显隐不再触发 ListView 重建层级。

### 5. Hero 转场兼容

**选择**: Overlay entry 内仍使用 `HeroVideoPlayer`（`useHero: true`），push 详情前不 remove entry（或 push 期间保持 entry 直至 route 完成 Hero 飞行）。

**理由**: Hero 需要源 widget 在树中；push 后立即 remove 会破坏动画。pop 返回后 entry 仍可见。

**实现细节**: push 详情时不 hide overlay；pop 后 overlay 仍显示。

### 6. 拖动更新

**选择**: 拖动时更新 `_floatingOffset` 并调用 `entry.markNeedsBuild()`。

**备选**: StatefulBuilder 包裹 entry 内容 → 也可，但 markNeedsBuild 更轻量。

## Risks / Trade-offs

- **[Risk] OverlayEntry 未 remove 导致泄漏** → `dispose` 中强制 `remove`；hide 时也 remove entry
- **[Risk] Overlay 坐标与 SafeArea 不一致** → builder 内使用 `MediaQuery.padding` 约束 clamp
- **[Trade-off] 小窗仅在中间页存活** → 离开中间页（pop）时 overlay 随 page dispose 移除，符合当前 scope

## Migration Plan

1. 新增 `hero_video_floating_overlay.dart`
2. 重构 `hero_video_floating_player.dart`（提取纯 UI widget，去掉 Positioned 外层或保留为 overlay 内使用）
3. 简化 `hero_video_middle_page.dart`
4. 验证交互与 `flutter analyze`

## Open Questions

- 无；默认小窗 scope 限定在中间页生命周期内。
