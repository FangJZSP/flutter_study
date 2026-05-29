## 1. 常量与组件

- [x] 1.1 在 `hero_video_constants.dart` 增加悬浮窗默认宽高、边距常量
- [x] 1.2 新增 `hero_video_floating_player.dart`：可拖拽 `Positioned` 悬浮卡片，含 `VideoPlayer`、关闭按钮、Hero 包裹

## 2. 中间页

- [x] 2.1 新增 `hero_video_middle_page.dart`：接收共享 `VideoPlayerController`
- [x] 2.2 实现可滚动模拟内容（ListView 占位条目）
- [x] 2.3 实现内嵌视频区与「小窗播放」切换逻辑（同一 controller，同一时刻仅一处渲染 VideoPlayer）
- [x] 2.4 集成 `HeroVideoFloatingPlayer`，支持拖动、关闭、再次打开
- [x] 2.5 点击悬浮窗 push `HeroVideoDetailPage`，传入同一 controller 与 heroTag

## 3. 导航调整

- [x] 3.1 修改 `hero_video_list_page.dart`：点击卡片 push 中间页而非详情页
- [x] 3.2 更新列表页文案，说明新路径「列表 → 中间页 → 详情」

## 4. 文档与注释

- [x] 4.1 在中间页或悬浮窗组件添加注释：悬浮窗不重建 Controller，仅改变 VideoPlayer 的布局位置
- [x] 4.2 更新 `hero_video_demo.dart` 运行说明

## 5. 验证

- [x] 5.1 验证：列表 → 中间页，视频连续播放
- [x] 5.2 验证：中间页收起为小窗并拖动，滚动内容时小窗保持顶层
- [x] 5.3 验证：小窗点击进入详情 Hero 转场，pop 后进度与状态保留
- [x] 5.4 `flutter analyze lib/hero_video/` 无新增 error
