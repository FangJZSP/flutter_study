## Context

Flutter 渲染架构分三棵树：

| 树 | 职责 | Hero 中的角色 |
|----|------|---------------|
| Widget | 配置描述，immutable | `Hero` widget、`placeholderBuilder`、飞行 `shuttle` |
| Element | 实例化、生命周期、挂载关系 | `_HeroState`、`_allHeroesFor` 遍历 Element 匹配 tag |
| RenderObject | 布局、绘制、命中测试 | `RenderBox.size`、`localToGlobal` 计算飞行 Rect |

本项目 `lib/hero_video/` 已用 Hero + Overlay 小窗 + 共享 Controller 演示视频转场，适合作为分析锚点。

源码参考：`packages/flutter/lib/src/widgets/heroes.dart`（Flutter SDK）。

## Goals / Non-Goals

**Goals:**

- 文档化 Hero push 转场全链路在三棵树上的行为
- 引用源码关键类/方法：`HeroController`、`_HeroState`、`Hero._allHeroesFor`、`_HeroFlight`
- 解释「为何 Controller 在 Hero 外才能保状态」与「Hero 如何只动 RenderObject 层几何」
- 与本 Demo 的 `heroTag`、Overlay 小窗、详情页 Hero 对照说明

**Non-Goals:**

- 不 fork 或修改 Flutter 框架源码
- 不覆盖 Hero 全部 API（`flightShuttleBuilder`、`HeroMode` 等仅简要提及）
- 不写通用 Flutter 渲染引擎教程

## Decisions

### 1. 文档结构与存放位置

**选择**: `lib/hero_video/docs/hero_three_trees_analysis.md`

**章节**:

1. 三棵树回顾（精简）
2. Phase 0：路由 push 前 — 两页各自 Hero 子树
3. Phase 1：`HeroController._maybeStartHeroTransition` — Element 树匹配
4. Phase 2：`startFlight` / placeholder — Widget 树占位
5. Phase 3：`_HeroFlight` + OverlayEntry — 第四层飞行 RenderObject
6. Phase 4：动画结束 `endFlight` — 三棵树恢复
7. 与本项目 Demo 对照表
8. 常见误区（GlobalKey 冲突、双 VideoPlayer 等）

### 2. 源码分析重点（按三棵树）

#### Widget 树

- `Hero` 是 `StatefulWidget`，`createState` → `_HeroState`
- 飞行中 `build` 返回 `SizedBox` + `Offstage` 占位，真实 child 可能被 `Offstage(offstage: true)` 隐藏
- push 时 fromHero `startFlight(shouldIncludedChildInPlaceholder: true)` 可保留 child 在占位 Widget 子树中（**Element 树不销毁**）
- 飞行 `shuttle` 由 `flightShuttleBuilder` 或 toHero 的 child 构建，是 Overlay 中的**新 Widget 子树**

#### Element 树

- `Hero._allHeroesFor` 通过 `context.visitChildElements(visitor)` 遍历 **Element 树**（非 Widget 树），按 `tag` 收集 `_HeroState`
- 匹配 fromRoute / toRoute 的 `subtreeContext` 下同名 tag 的 Hero
- `_HeroState` 是 `StatefulElement` 的 State，飞行期间 Element **仍挂载**在各自 Route 子树中
- OverlayEntry 插入 Navigator Overlay 的 Element 子树，飞行 widget 挂载于此

#### RenderObject 树

- `startFlight`：`context.findRenderObject() as RenderBox` 读取源 Hero **布局尺寸** → `_placeholderSize`
- `_HeroFlightManifest.fromHeroLocation / toHeroLocation`：通过 `RenderBox.localToGlobal` 获取全局 Rect
- 飞行层：`OverlayEntry` → `AnimatedBuilder` → `Positioned` + `FadeTransition`，每帧 `heroRectTween.evaluate` 更新 **RenderObject 布局位置**
- 动画结束：`overlayEntry.remove()` 移除飞行 RenderObject 子树；`endFlight` 恢复源/目标 Hero 可见性

### 3. 与 VideoPlayer / Controller 的关系（文档必写）

- Hero 动画作用在 **Widget/RenderObject 几何层**，不持有 `VideoPlayerController`
- 若 fromHero 保留 child（Offstage），Element 不销毁，PlatformView/Texture 可连续
- 若 push 时新建 Controller，即使 Hero 飞行也会 re-init — 与三棵树无关，是状态所有权问题
- 本项目 Overlay 小窗与 Hero 飞行层都使用 Overlay，但用途不同：小窗是应用层 entry，Hero 飞行是 `_HeroFlight` 临时 entry

### 4. 可选 Demo 注释

**选择**: 在 `hero_video_player.dart` 文件头增加一行指向分析文档的链接。

## Risks / Trade-offs

- **[Risk] Flutter 版本差异** → 文档注明基于当前 SDK（3.35.x）`heroes.dart`，核心机制稳定
- **[Trade-off] 中文技术文档** → 源码类名/方法名保留英文

## Migration Plan

1. 编写 `hero_three_trees_analysis.md`
2. 可选更新模块注释
3. 无运行时验证，review 文档完整性即可

## Open Questions

- 无；默认输出 markdown 文档，不制作独立示例页。
