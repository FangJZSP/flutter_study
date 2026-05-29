## Context

`lib/hero_video/` 已实现列表 → 详情 Hero 转场，Controller 在列表页创建并跨路由传递。用户希望在中间增加一页，演示「视频缩小为悬浮窗、继续播放的同时浏览页面内容」，再进入详情全屏。

当前导航：`HeroVideoListPage` → `HeroVideoDetailPage`（直接 push）。

## Goals / Non-Goals

**Goals:**

- 插入中间页 `HeroVideoMiddlePage`，承载模拟内容列表（可滚动）
- 提供应用内**可拖拽悬浮窗**，绑定同一 `VideoPlayerController`
- 悬浮窗支持：拖动、关闭/再次打开、点击进入详情（Hero 全屏）
- 导航链：列表 → 中间页 → 详情；全程播放状态不丢失
- 说明注释：悬浮窗与 Hero 均不重建 Controller

**Non-Goals:**

- 不实现系统级 PiP（Picture-in-Picture），仅用 Flutter 应用内 Overlay
- 不引入 `pip_view`、`floating` 等第三方包
- 不支持多视频、多悬浮窗

## Decisions

### 1. 导航与 Controller 传递

**选择**: 列表页仍创建并持有 Controller；push 中间页时传入 controller；中间页 push 详情时继续传入同一实例。

**理由**: 与现有 Hero Demo 一致，列表页 `dispose` 前 controller 不被释放；中间页、详情页均不 `dispose` controller。

**路由**:

```
ListPage (owns controller)
  └─push→ MiddlePage(controller)
            ├─ 悬浮窗 overlay（同 controller）
            └─push→ DetailPage(controller, heroTag)
```

### 2. 悬浮窗实现：Stack + Positioned + GestureDetector

**选择**: 在中间页 `Scaffold` 的 `body` 使用 `Stack`：底层为可滚动内容，顶层为 `Positioned` 包裹的悬浮卡片（含 `VideoPlayer`、关闭按钮、拖动手势）。

**理由**: 零依赖、行为可控、适合学习 Demo。

**备选**: `OverlayEntry` 全局悬浮 → 生命周期与路由耦合更复杂，本变更不采用。

### 3. Hero tag 分离

**选择**:

- 列表 ↔ 中间页：可选 Hero（列表缩略图 → 中间页内嵌视频区域），tag: `hero-video-king-list`
- 中间页/悬浮窗 ↔ 详情：tag 沿用 `HeroVideoConstants.heroTag`（`hero-video-king`）

**理由**: 悬浮窗与详情 Hero 若共用 tag 会在同一 route 树内冲突；悬浮窗点击全屏时，先隐藏 overlay 内 VideoPlayer 或让 Hero 从悬浮窗位置飞向详情。

**简化方案**: 中间页内嵌区域不使用 Hero；仅悬浮窗 → 详情使用 Hero。列表 → 中间页用普通 push（无 Hero），减少 tag 管理复杂度。

### 4. 悬浮窗交互

| 操作 | 行为 |
|------|------|
| 进入中间页 | 默认显示内嵌视频区；提供「小窗播放」按钮收起为悬浮窗 |
| 拖动 | 更新 `Offset`，限制在 SafeArea 内 |
| 点击悬浮窗（非按钮区） | push 详情页，Hero 从悬浮窗飞向全屏 |
| 关闭悬浮窗 | 隐藏 overlay，视频暂停或继续（默认继续，仅隐藏 UI） |
| 再次打开 | 从当前播放位置恢复悬浮窗 |

### 5. 文件结构

```
lib/hero_video/
  hero_video_middle_page.dart      # 中间页
  hero_video_floating_player.dart  # 可拖拽悬浮窗组件
  hero_video_list_page.dart        # 修改：push 中间页
  hero_video_constants.dart        # 可选：新增 floating 默认尺寸常量
```

## Risks / Trade-offs

- **[Risk] Hero 与悬浮窗同时存在两个 VideoPlayer 绑定同一 controller** → 同一时刻只在一处渲染 `VideoPlayer`；切换悬浮/内嵌时切换可见性，避免双实例
- **[Risk] 拖动与点击冲突** → 拖动用 `onPanUpdate`，点击用 `onTap` + 拖动阈值区分
- **[Trade-off] 非系统 PiP** → 离开 App 后无法继续小窗，符合 Non-Goal

## Migration Plan

1. 新增 `hero_video_floating_player.dart`、`hero_video_middle_page.dart`
2. 修改 `hero_video_list_page.dart` 的 `_openDetail` → `_openMiddle`
3. 更新模块注释与 `hero_video_demo.dart` 说明新路径
4. 手动验证：列表 → 中间页小窗拖动 → 详情 Hero → 返回

## Open Questions

- 列表 → 中间页是否需要 Hero：默认**不需要**，降低实现复杂度。
