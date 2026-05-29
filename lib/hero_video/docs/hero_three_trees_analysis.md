# Hero 源码与 Flutter 三棵树

> 基于 Flutter SDK `packages/flutter/lib/src/widgets/heroes.dart`（约 3.35.x）。
> 结合本项目 `lib/hero_video/` Demo 阅读。

## 1. 三棵树回顾

Flutter UI 分三层，职责不同：

| 树 | 是什么 | 典型 API | 生命周期 |
|----|--------|----------|----------|
| **Widget 树** | 配置描述（immutable） | `Hero(child: ...)` | 每次 `build` 可重建 |
| **Element 树** | Widget 的实例化挂载点 | `StatefulElement`、`visitChildElements` | `mount` / `unmount` |
| **RenderObject 树** | 布局、绘制、命中测试 | `RenderBox`、`findRenderObject()` | 与 Element 1:1（通常） |

**关键结论**：Hero 转场同时操作三棵树——Widget 换占位、Element 遍历配对、RenderObject 插值位置；但 **不持有业务状态**（如 `VideoPlayerController`）。

```
Navigator
├── Route A (列表/中间页)
│   └── Element 子树
│       └── Hero(tag) → _HeroState → RenderBox (源矩形)
├── Route B (详情页)
│   └── Element 子树
│       └── Hero(tag) → _HeroState → RenderBox (目标矩形)
└── Overlay (Navigator 级)
    └── OverlayEntry ← _HeroFlight 临时插入，飞行中的 Positioned shuttle
```

---

## 2. Push 转场时间线（分阶段）

### Phase 0：Push 前

两页各自有一棵 Route 子树，各含 `Hero(tag: 'xxx', child: ...)`。

- **Widget 树**：源页、目标页各一份 `Hero` 配置
- **Element 树**：两个 `StatefulElement`，State 均为 `_HeroState`
- **RenderObject 树**：两个 `RenderBox`，各有 `size` 与全局位置

本项目：`HeroVideoListPage` → `HeroVideoMiddlePage` → `HeroVideoDetailPage`，详情页与悬浮窗共用 `HeroVideoConstants.heroTag`。

---

### Phase 1：Element 树匹配 — `Hero._allHeroesFor`

`HeroController._maybeStartHeroTransition` 在路由动画就绪后，分别从 **fromRoute / toRoute 的 subtreeContext** 收集 Hero：

```dart
// heroes.dart — Hero._allHeroesFor
void visitor(Element element) {
  final Widget widget = element.widget;
  if (widget is Hero) {
    final StatefulElement hero = element as StatefulElement;
    final Object tag = widget.tag;
    // ...
    inviteHero(hero, tag);
  }
  element.visitChildren(visitor);
}
context.visitChildElements(visitor);
```

**三棵树视角**：

| 树 | 行为 |
|----|------|
| Element | `visitChildElements` 遍历 **Element 树**（不是 Widget 树），按 `tag` 建立 `Map<Object, _HeroState>` |
| Widget | 仅读取 `element.widget is Hero` 判断类型 |
| RenderObject | 此阶段尚未参与 |

**要点**：配对依据是 Element 实例 + `tag`，同一 subtree 内 tag 必须唯一，否则 `FlutterError: multiple heroes share the same tag`。

---

### Phase 2：Widget 树占位 — `_HeroState.startFlight` / `build`

匹配成功后，源 Hero 调用 `startFlight`：

```dart
// heroes.dart — _HeroState.startFlight
void startFlight({bool shouldIncludedChildInPlaceholder = false}) {
  _shouldIncludeChild = shouldIncludedChildInPlaceholder;
  final RenderBox box = context.findRenderObject()! as RenderBox;
  setState(() {
    _placeholderSize = box.size;  // 从 RenderObject 读尺寸
  });
}
```

飞行期间 `build` 返回占位结构：

```dart
// heroes.dart — _HeroState.build（简化）
return SizedBox(
  width: _placeholderSize?.width,
  height: _placeholderSize?.height,
  child: Offstage(
    offstage: showPlaceholder,
    child: TickerMode(
      enabled: !showPlaceholder,
      child: KeyedSubtree(key: _key, child: widget.child),
    ),
  ),
);
```

**三棵树视角**：

| 树 | 行为 |
|----|------|
| Widget | 配置从「直接 child」变为 `SizedBox + Offstage + 原 child」` |
| Element | **通常不 unmount**；push 时 fromHero 可 `shouldIncludedChildInPlaceholder: true`，child 留在占位子树 |
| RenderObject | 占位 `SizedBox` 维持原布局槽位，避免列表/reflow 塌陷 |

**与 VideoPlayer**：若 child（`VideoPlayer`）留在 Offstage 子树且 Element 未销毁，底层 Texture/PlatformView 可继续解码；但 **播放进度仍由 `VideoPlayerController` 维护**，Hero 不参与。

---

### Phase 3：RenderObject 边界 + Overlay 飞行 — `_HeroFlight`

#### 3.1 读取起止矩形（RenderObject 树）

```dart
// heroes.dart — _HeroFlightManifest（概念）
// fromHeroLocation / toHeroLocation 通过 RenderBox.localToGlobal 转为全局 Rect
final RenderBox box = context.findRenderObject()! as RenderBox;
return MatrixUtils.transformRect(box.localToGlobal(...), ...);
```

#### 3.2 插入 OverlayEntry（Element + RenderObject）

```dart
// heroes.dart — _HeroFlight._buildOverlay
Widget _buildOverlay(BuildContext context) {
  return AnimatedBuilder(
    animation: _proxyAnimation,
    child: shuttle,  // 飞行中显示的 Widget 子树
    builder: (context, child) {
      final Rect rect = heroRectTween.evaluate(_proxyAnimation)!;
      final RelativeRect offsets = RelativeRect.fromSize(rect, manifest.navigatorSize);
      return Positioned(
        top: offsets.top,
        right: offsets.right,
        bottom: offsets.bottom,
        left: offsets.left,
        child: IgnorePointer(
          child: FadeTransition(opacity: _heroOpacity, child: child),
        ),
      );
    },
  );
}
// manifest.overlay.insert(overlayEntry = OverlayEntry(builder: _buildOverlay));
```

**三棵树视角**：

| 树 | 行为 |
|----|------|
| Widget | Overlay 中新建 **shuttle** 子树（默认用 toHero 的 child 外观） |
| Element | `OverlayEntry` 插入 Navigator Overlay 的 Element 层，与两页 Route 并列 |
| RenderObject | 每帧 `RectTween.evaluate` → 更新 `Positioned` 四边 → **纯几何插值** |

此时屏幕上同时存在：

1. 源 Route 内 Hero 占位（Offstage 可能仍含真实 child）
2. 目标 Route 内 Hero（可能尚未完全可见）
3. Overlay 上飞行的 shuttle（**第三条渲染通路**）

---

### Phase 4：动画结束 — 清理与恢复

```dart
// heroes.dart — _HeroFlight._performAnimationUpdate（animation 结束）
overlayEntry!.remove();
overlayEntry!.dispose();
manifest.fromHero.endFlight(keepPlaceholder: status.isCompleted);
manifest.toHero.endFlight(keepPlaceholder: status.isDismissed);
```

```dart
// heroes.dart — _HeroState.endFlight
void endFlight({bool keepPlaceholder = false}) {
  if (keepPlaceholder || _placeholderSize == null) return;
  _placeholderSize = null;
  if (mounted) setState(() {});  // Widget 树恢复为正常 Hero child
}
```

**三棵树视角**：

| 树 | 行为 |
|----|------|
| Widget | 去掉占位，恢复显示真实 child |
| Element | 移除 OverlayEntry 对应子树；Route 内 Hero Element 保持 |
| RenderObject | 移除飞行层 RenderObject；目标 Hero 的 RenderBox 接管最终布局 |

---

## 3. HeroController 的角色

`MaterialApp` 默认向 `Navigator.observers` 注册 `HeroController`：

- 监听 `didChangeTop` / `didStartUserGesture` 等
- 调用 `_maybeStartHeroTransition` 启动 `_HeroFlight`
- 维护 `Map<Object, _HeroFlight> _flights`（按 tag 索引进行中的飞行）

Hero 动画 **不由单个 Hero widget 驱动**，而是由 Navigator 级 Observer 协调两棵 Route 子树 + Overlay。

---

## 4. 与本项目 Demo 对照

| 概念 | Flutter Hero 源码 | 本项目 `lib/hero_video/` |
|------|-------------------|---------------------------|
| 跨页配对 | `_allHeroesFor` 按 `heroTag` 匹配 Element | `HeroVideoConstants.heroTag` |
| 几何转场 | `_HeroFlight` + OverlayEntry + RectTween | `HeroVideoPlayer` 包裹 `Hero` + `VideoPlayer` |
| 应用内小窗 | （框架无此概念） | `HeroVideoFloatingOverlay` 自建 OverlayEntry |
| 播放状态 | **不管理** | `VideoPlayerController` 在 `HeroVideoListPage` 创建，经中间页/详情页传递 |
| 单实例渲染 | 飞行时 shuttle 与占位分离 | 同一 controller **同一时刻只在一处** `VideoPlayer`（内嵌或小窗） |

### 4.1 Hero 三棵树 vs VideoPlayerController

| 维度 | Hero | VideoPlayerController |
|------|------|------------------------|
| 所属层 | Widget / Element / RenderObject 几何 | Dart 业务状态 + 平台纹理 |
| 转场时 | 插值 Rect、临时 Overlay shuttle | 若实例不变，`position` / `isPlaying` 持续更新 |
| 常见错误 | 以为 Hero 会「保存进度」 | 在目标页 `new VideoPlayerController` 导致重播 |

**正确分工**：

- **Hero**：让用户「看见」同一团像素从 A 飞到 B
- **Controller**：让视频「真的」从同一进度继续播

二者正交，Demo 中必须同时做对。

### 4.2 两种 Overlay 的区别

| | Hero `_HeroFlight` | `HeroVideoFloatingOverlay` |
|--|-------------------|----------------------------|
| 触发 | Navigator 路由切换 | 用户点击「小窗播放」 |
| 生命周期 | 动画结束自动 remove | 用户关闭 / 页面 dispose |
| 目的 | 页面转场视觉连续 | 浏览内容时悬浮播放 |
| 坐标 | RectTween 插值 | 手势拖动 + clamp |

---

## 5. 常见误区

### 5.1 同一 subtree 重复 `heroTag`

`Hero._allHeroesFor` 会抛错。悬浮窗与内嵌视频 **不能同时** 带相同 tag 的 Hero；本项目用 `useHero: showEmbeddedVideo` 控制仅一处启用 Hero。

### 5.2 同一 `VideoPlayerController` 绑定两个 `VideoPlayer`

`video_player` 不允许多 Widget 同时持有同一 controller。小窗与内嵌区必须 **互斥显示**（见 `HeroVideoMiddlePage.showEmbeddedVideo`）。

### 5.3 飞行期间 GlobalKey 冲突

源码注释（`Hero.flightShuttleBuilder`）：飞行时 from/to 子树与 shuttle **同时存在于 Widget 树**，GlobalKey 必须全局唯一。视频 widget 避免在源、目标、shuttle 上复用同一 GlobalKey。

### 5.4 在 Hero 内创建 Controller

即使 Element 因 Offstage 保留，新建 Controller 仍会 `initialize()` 从头播放。Controller 应放在 **Hero 外层**、生命周期覆盖 push/pop 的 State 中（见 `HeroVideoListPage`）。

### 5.5 混淆 Hero Overlay 与应用 Overlay

Hero 飞行 OverlayEntry 由框架管理；应用小窗 OverlayEntry 由 `HeroVideoFloatingOverlay` 管理。二者叠加时注意 z-order，且不要共用同一 `heroTag` 导致误配对。

---

## 6. 源码索引（heroes.dart）

| 符号 | 作用 | 主要涉及树 |
|------|------|------------|
| `Hero` | StatefulWidget，tag + child | Widget |
| `Hero._allHeroesFor` | Element 遍历配对 | Element |
| `_HeroState.startFlight` / `endFlight` | 占位与恢复 | Widget + RenderObject |
| `_HeroState.build` | Offstage 占位 | Widget |
| `HeroController` | NavigatorObserver，启动转场 | Element |
| `_HeroFlight` | 管理一次飞行 | 三者 |
| `_HeroFlight._buildOverlay` | OverlayEntry + Positioned 插值 | RenderObject |
| `_HeroFlightManifest` | from/to Rect、animation | RenderObject |

---

## 7. 延伸阅读

- [Hero class - Flutter API](https://api.flutter.dev/flutter/widgets/Hero-class.html)
- 本项目运行：`flutter run -t lib/hero_video/hero_video_main.dart`
- 相关模块：`hero_video_list_page.dart`、`hero_video_middle_page.dart`、`hero_video_floating_overlay.dart`
