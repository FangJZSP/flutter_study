## Why

现有 Hero 视频 Demo 已说明 Controller 如何保状态，但未深入解释 **Hero 源码如何利用 Flutter 三棵树（Widget / Element / RenderObject）** 完成跨路由飞行动画。补充源码级分析文档，可帮助理解 Hero 转场与 Overlay 小窗、VideoPlayer 状态保持之间的关系。

## What Changes

- 新增 Hero 三棵树源码分析文档（`lib/hero_video/docs/` 或模块内 markdown）
- 结合 Flutter 框架 `heroes.dart` 关键路径，分阶段说明 push/pop 时三棵树的变化
- 对照本项目的 `HeroVideoPlayer` / `HeroVideoFloatingOverlay` Demo，标注对应源码机制
- 不修改运行时行为，纯文档与注释增强

## Capabilities

### New Capabilities

- `hero-three-trees-analysis`: Hero 源码三棵树分析文档，覆盖 Widget 占位、Element 遍历匹配、RenderObject 边界插值与 Overlay 飞行层。

### Modified Capabilities

（无）

## Impact

- **代码**: 新增文档文件；可选在 `hero_video_list_page.dart` 增加指向文档的链接注释
- **依赖**: 无
- **行为**: 无运行时变更
