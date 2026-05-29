## 1. 文档编写

- [x] 1.1 创建 `lib/hero_video/docs/hero_three_trees_analysis.md`
- [x] 1.2 编写「三棵树回顾」精简说明
- [x] 1.3 编写 push 转场分阶段分析（Element 匹配 → Widget 占位 → RenderObject 边界 → Overlay 飞行 → 结束清理）
- [x] 1.4 引用 `heroes.dart` 关键源码片段与行级说明（HeroController、_HeroState.startFlight/endFlight、_allHeroesFor、_HeroFlight._buildOverlay）

## 2. Demo 对照

- [x] 2.1 增加与本项目 hero_video 模块的对照表（Controller / Hero / Overlay 小窗）
- [x] 2.2 说明 Hero 三棵树机制 vs VideoPlayerController 状态保持的区别与联系
- [x] 2.3 补充常见误区（GlobalKey 冲突、同一 controller 双 VideoPlayer、Hero tag 重复）

## 3. 可发现性

- [x] 3.1 在 `hero_video_player.dart` 或 `hero_video_demo.dart` 添加指向分析文档的注释链接
- [x] 3.2 通读文档，确保章节完整、术语一致

## 4. 验证

- [x] 4.1 确认文档文件存在且 markdown 结构正确
- [x] 4.2 确认至少一处源码引用路径准确（`heroes.dart`）
