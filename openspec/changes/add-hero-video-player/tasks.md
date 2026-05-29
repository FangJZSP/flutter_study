## 1. 依赖与资源

- [x] 1.1 在 `pubspec.yaml` 将 `video_player` 约束为 `^2.10.1`（Dart 3.9.2 下 2.11.1 不可解析）
- [x] 1.2 在 `flutter.assets` 注册 `assets/video/king.mp4`
- [x] 1.3 运行 `flutter pub get` 确认依赖解析成功

## 2. 模块结构

- [x] 2.1 创建 `lib/hero_video/` 目录
- [x] 2.2 新增 `hero_video_constants.dart`（`heroTag`、asset 路径常量）
- [x] 2.3 新增可复用组件 `hero_video_player.dart`（`Hero` + `AspectRatio` + `VideoPlayer`，接收外部 `VideoPlayerController`）

## 3. 列表页（Controller 持有者）

- [x] 3.1 实现 `hero_video_list_page.dart`：在 State 中 `VideoPlayerController.asset(...)` 并 `initialize`
- [x] 3.2 列表页展示缩略图 Hero 视频、播放/暂停控制
- [x] 3.3 点击卡片 `Navigator.push` 到详情页，构造函数传入同一 `controller` 与 `heroTag`
- [x] 3.4 在 `dispose` 中 `controller.dispose()`（确保 push 期间不 dispose）

## 4. 详情页

- [x] 4.1 实现 `hero_video_detail_page.dart`：接收共享 `VideoPlayerController`，不新建 controller
- [x] 4.2 全屏布局包裹相同 `heroTag` 的 Hero + `VideoPlayer`
- [x] 4.3 使用 `Material(type: MaterialType.transparency)` 避免 Hero 飞行裁剪问题
- [x] 4.4 提供返回按钮，`Navigator.pop` 回到列表

## 5. 原理说明与入口

- [x] 5.1 在 `hero_video_list_page.dart` 或模块顶文件添加注释：说明播放状态由 Controller 跨路由保持，Hero 仅负责视觉转场
- [x] 5.2 新增 `hero_video_demo.dart` 导出列表页，并在注释中说明如何将 `home` 设为该页面进行验证
- [x] 5.3 （可选）新增 `hero_video_main.dart` 独立 `runApp` 入口，便于不改动现有 `main.dart` 运行

## 6. 验证

- [x] 6.1 运行 Demo：播放中进入详情，确认转场过程中视频不中断
- [x] 6.2 返回列表，确认进度与播放/暂停状态一致
- [x] 6.3 `flutter analyze` 对新文件无新增 error
